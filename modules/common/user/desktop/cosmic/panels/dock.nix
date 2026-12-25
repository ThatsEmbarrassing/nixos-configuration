{ mkRON }: {
  name = "Dock";
  anchor = mkRON "enum" "Bottom";
  anchor_gap = false;
  autohide = mkRON "optional" {
    wait_time = 100;
    transition_time = 200;
    handle_size = 4;
    unhide_delay = 200;
  };
  autohover_delay_ms = mkRON "optional" 500;
  background = mkRON "enum" "Dark";
  border_radius = 0;
  exclusive_zone = false;
  expand_to_edges = true;
  keyboard_interactivity = mkRON "enum" "OnDemand";
  layer = mkRON "enum" "Top";
  margin = 0;
  opacity = 0.0;
  output = mkRON "enum" "All";
  padding = 4;
  padding_overlap = 0.5;
  size = mkRON "enum" "XS";
  spacing = 0;
  plugins_center = mkRON "optional" null;
  plugins_wings = mkRON "optional" (
    mkRON "tuple" [
      [
        "com.system76.CosmicAppletPower"
      ]
      [
        "io.github.cosmic_utils.minimon-applet"
      ]
    ]
  );
}
