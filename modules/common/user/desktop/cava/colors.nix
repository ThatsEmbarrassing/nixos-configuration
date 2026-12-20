_:
let
  horizon = [
    0.096
    0.218
    0.43
    0.58
  ];
  ice = [
    0.18
    0.34
    0.59
    0.51
  ];
  moon = [
    0.32
    0.49
    0.72
    0.34
  ];
in
{
  programs.cava-bg.settings.colors = {
    use_gradient = true;
    gradient_direction = "LeftToRight";
    palette = [
      horizon
      ice
      moon
      ice
      horizon
    ];
  };
}
