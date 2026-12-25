{
  inputs,
  root,
  system,
  unstable,
}:
let
  inherit (inputs.nixpkgs) lib;

  call = lib.callPackageWith {
    inherit
      inputs
      root
      system
      unstable
      lib
      ;
  };
in
overlay:
if builtins.isPath overlay then
  call overlay { }
else
  overlay
