from pathlib import Path

import cv2
import numpy as np


def read_bgr(path: Path, label: str):
    image = cv2.imread(str(path), cv2.IMREAD_COLOR)
    if image is None:
        raise ValueError(f"Could not read {label} image: {path}")
    return image


def write_image(path: Path, image) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    if not cv2.imwrite(str(path), image):
        raise OSError(f"Could not write image: {path}")


def resize_cover(image, target_width: int, target_height: int, crop_y: float = 0.5):
    """Resize an image to cover the target canvas, then crop it to exact dimensions."""
    source_height, source_width = image.shape[:2]
    scale = max(target_width / source_width, target_height / source_height)

    resized_width = max(target_width, round(source_width * scale))
    resized_height = max(target_height, round(source_height * scale))
    resized = cv2.resize(
        image,
        (resized_width, resized_height),
        interpolation=cv2.INTER_CUBIC,
    )

    overflow_x = resized_width - target_width
    overflow_y = resized_height - target_height
    left = overflow_x // 2
    top = round(overflow_y * min(max(crop_y, 0.0), 1.0))

    return resized[top : top + target_height, left : left + target_width]


def bgr(color: str):
    red, green, blue = bytes.fromhex(color.removeprefix("#"))
    return blue, green, red


def colorize(gray, ramp):
    # Extra stops in the shadows preserve rock detail and faint stars.
    levels = (0, 32, 64, 128, 192, 255)
    if len(ramp) != len(levels):
        raise ValueError(f"Expected {len(levels)} colour stops, got {len(ramp)}")
    colors = np.array([bgr(color) for color in ramp])
    table = np.stack(
        [np.interp(np.arange(256), levels, channel) for channel in colors.T],
        axis=1,
    )
    return table.round().astype(np.uint8)[gray]
