import argparse
import json
from pathlib import Path

from common import read_bgr, write_image
from composite import compose_layers
from fog import generate_fog
from mountains import generate_mountains
from sky import generate_sky, grade_sky


def parse_args():
    parser = argparse.ArgumentParser(
        description="Generate the image assets used by cava-bg parallax."
    )
    parser.add_argument("--wallpaper", required=True, type=Path)
    parser.add_argument("--sky", required=False, type=Path)
    parser.add_argument("--layers-config", required=True, type=Path)
    parser.add_argument("--output", required=True, type=Path)
    return parser.parse_args()


def main():
    args = parse_args()

    wallpaper = read_bgr(args.wallpaper, "wallpaper")
    height, width = wallpaper.shape[:2]

    with args.layers_config.open("r", encoding="utf-8") as config_file:
        specification = json.load(config_file)

    layers_directory = args.output / "layers"
    previews_directory = args.output / "previews"
    metadata_directory = args.output / "metadata"

    layers_directory.mkdir(parents=True, exist_ok=True)
    previews_directory.mkdir(parents=True, exist_ok=True)
    metadata_directory.mkdir(parents=True, exist_ok=True)

    theme_name = specification["theme"]
    if theme_name not in specification["themes"]:
        raise ValueError(f"Unknown parallax theme: {theme_name}")
    theme = specification["themes"][theme_name]
    generated_layers = {
        "sky.png": grade_sky(generate_sky(wallpaper, args.sky, theme["crop_y"]), theme),
        "mountains.png": generate_mountains(wallpaper, theme["mountains"]),
        "fog.png": generate_fog(height, width, theme["fog"]),
    }

    for filename, image in generated_layers.items():
        if image.shape[:2] != (height, width):
            raise ValueError(
                f"Generated layer {filename} has unexpected dimensions "
                f"{image.shape[1]}x{image.shape[0]}"
            )
        write_image(layers_directory / filename, image)

    layer_specs = specification.get("layers", [])
    palette_names = set(specification.get("palette", {}).get("include", []))

    composite = compose_layers(layers_directory, layer_specs)
    enabled_names = {
        layer["name"] for layer in layer_specs if layer.get("enabled", True)
    }
    if enabled_names <= palette_names:
        palette = composite
    else:
        palette = compose_layers(
            layers_directory, layer_specs, included_names=palette_names
        )

    write_image(previews_directory / "composite.png", composite)
    write_image(previews_directory / "palette.png", palette)

    manifest = {
        "schema_version": 1,
        "theme": theme_name,
        "sources": {
            "wallpaper": args.wallpaper.name,
            "sky": args.sky.name if args.sky is not None else None,
        },
        "canvas": {
            "width": width,
            "height": height,
            "color_channels": "BGR",
        },
        "layers": [
            {
                "name": layer["name"],
                "file": layer["file"],
                "enabled": layer.get("enabled", True),
                "z_index": layer["z_index"],
                "opacity": layer.get("opacity", 1.0),
                "blend_mode": layer.get("blend_mode", "Normal"),
                "offset": layer.get("offset", [0.0, 0.0]),
            }
            for layer in layer_specs
        ],
        "palette_layers": sorted(palette_names),
    }

    manifest_path = metadata_directory / "manifest.json"
    manifest_path.write_text(
        json.dumps(manifest, ensure_ascii=False, indent=2) + "\n",
        encoding="utf-8",
    )


if __name__ == "__main__":
    main()
