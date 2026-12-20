from pathlib import Path

import cv2
import numpy as np

# cava-bg uses sRGB textures and prefers an sRGB output surface. Alpha is linear.
_SRGB = np.arange(256, dtype=np.float32) / 255.0
_LINEAR = np.where(_SRGB <= 0.04045, _SRGB / 12.92, ((_SRGB + 0.055) / 1.055) ** 2.4)


def encode_srgb(linear):
    linear = np.clip(linear, 0.0, 1.0)
    srgb = np.where(
        linear <= 0.0031308, linear * 12.92, 1.055 * linear ** (1 / 2.4) - 0.055
    )
    return np.rint(srgb * 255).astype(np.uint8)


def read_layer(path: Path):
    image = cv2.imread(str(path), cv2.IMREAD_UNCHANGED)
    if image is None:
        raise ValueError(f"Could not read parallax layer: {path}")

    if image.ndim != 3 or image.shape[2] not in (3, 4):
        raise ValueError(
            f"Expected a BGR or BGRA image for layer {path}, got shape {image.shape}"
        )

    color = cv2.LUT(image[:, :, :3], _LINEAR)
    if image.shape[2] == 4:
        alpha = image[:, :, 3].astype(np.float32) / 255.0
    else:
        alpha = np.ones(image.shape[:2], dtype=np.float32)

    return color, alpha


def shift_layer(color, alpha, offset, canvas_width: int, canvas_height: int):
    # A full viewport spans two units in cava-bg's normalized coordinates.
    offset_x = float(offset[0]) * canvas_width / 2
    offset_y = float(offset[1]) * canvas_height / 2
    if offset_x == 0.0 and offset_y == 0.0:
        return color, alpha

    transform = np.float32(
        [
            [1.0, 0.0, offset_x],
            [0.0, 1.0, offset_y],
        ]
    )

    premultiplied = color * alpha[:, :, None]
    shifted_alpha = cv2.warpAffine(
        alpha,
        transform,
        (canvas_width, canvas_height),
        flags=cv2.INTER_LINEAR,
        borderMode=cv2.BORDER_CONSTANT,
        borderValue=0,
    )
    shifted_premultiplied = cv2.warpAffine(
        premultiplied,
        transform,
        (canvas_width, canvas_height),
        flags=cv2.INTER_LINEAR,
        borderMode=cv2.BORDER_CONSTANT,
        borderValue=(0, 0, 0),
    )

    shifted_color = np.zeros_like(shifted_premultiplied)
    visible = shifted_alpha > 1e-6
    shifted_color[visible] = (
        shifted_premultiplied[visible] / shifted_alpha[visible, None]
    )

    return shifted_color, shifted_alpha


def blend_layer(destination, source, alpha, blend_mode: str):
    # In cava-bg 73dafb3, both modes select parallax_pipeline_normal.
    if blend_mode.casefold() not in ("normal", "screen"):
        raise ValueError(f"Unsupported blend mode in static compositor: {blend_mode}")

    alpha = np.clip(alpha[:, :, None], 0.0, 1.0)
    return destination * (1.0 - alpha) + source * alpha


def compose_layers(
    layers_directory: Path,
    layer_specs: list[dict],
    included_names: set[str] | None = None,
):
    active_layers = [
        layer
        for layer in layer_specs
        if layer.get("enabled", True)
        and (included_names is None or layer["name"] in included_names)
    ]
    active_layers.sort(key=lambda layer: layer["z_index"])

    if not active_layers:
        raise ValueError("No enabled layers selected for static composition")

    canvas = None
    for layer in active_layers:
        source, alpha = read_layer(layers_directory / layer["file"])
        if canvas is None:
            height, width = alpha.shape
            canvas = np.zeros_like(source)

        if source.shape[:2] != (height, width):
            raise ValueError(
                f"Layer {layer['name']} has dimensions {source.shape[1]}x"
                f"{source.shape[0]}, expected {width}x{height}"
            )

        source, alpha = shift_layer(
            source,
            alpha,
            layer.get("offset", [0.0, 0.0]),
            width,
            height,
        )
        alpha *= float(layer.get("opacity", 1.0))

        canvas = blend_layer(
            canvas,
            source,
            alpha,
            layer.get("blend_mode", "Normal"),
        )

    return encode_srgb(canvas)
