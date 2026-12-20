from pathlib import Path

import cv2
import numpy as np

from common import bgr, read_bgr, resize_cover


def generate_sky(wallpaper, sky_source: Path | None, crop_y: float):
    height, width = wallpaper.shape[:2]

    if sky_source is not None and sky_source.is_file():
        source = read_bgr(sky_source, "sky")
        return resize_cover(source, width, height, crop_y=crop_y)

    # Preserve the previous fallback: stretch the upper 48% of the wallpaper
    # across the complete output canvas.
    crop_height = max(1, int(height * 0.48))
    upper_part = wallpaper[:crop_height, :]
    return cv2.resize(
        upper_part,
        (width, height),
        interpolation=cv2.INTER_CUBIC,
    )


def grade_sky(sky, theme):
    """Tint shadows and midtones while protecting stars and lunar highlights."""
    strength = float(theme.get("sky_tint", 0.20))
    if not 0 <= strength <= 1:
        raise ValueError("sky_tint must be between 0 and 1")
    if strength == 0:
        return sky

    # Remove the neutral component so the tint also works on near-black skies.
    tint = np.array(bgr(theme["moon"][3]), dtype=np.float32)
    tint -= tint.min()

    # Attenuate by the brightest channel to protect coloured stars too.
    pixels = sky.astype(np.float32)
    weight = strength * np.clip((200 - pixels.max(axis=2)) / 130, 0, 1)
    result = pixels + weight[:, :, None] * tint
    return np.clip(np.rint(result), 0, 255).astype(np.uint8)
