pkgs: {
  terraform-providers.outscale_outscale = pkgs.callPackage ./terraform-provider-outscale {};
  packerPlugins.outscale = pkgs.callPackage ./packer-plugin-outscale {};
  openbaoPlugins.secrets-outscale = pkgs.callPackage ./vault-plugin-secrets-outscale {};
  oks-cli = pkgs.callPackage ./oks-cli {};
  octl = pkgs.callPackage ./octl {};
}
