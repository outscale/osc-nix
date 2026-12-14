{
  lib,
  stdenv,
  buildGo127Module,
  fetchFromGitHub,
}: let
  version = "1.6.2";
  apiVersion = "x5.0";
  platformSuffix = {
    x86_64-linux = "linux_amd64";
    aarch64-linux = "linux_arm64";
    x86_64-darwin = "darwin_amd64";
    aarch64-darwin = "darwin_arm64";
  };
  binName = "packer-plugin-outscale_v${version}_${apiVersion}_${platformSuffix.${stdenv.hostPlatform.system}}";
in
  buildGo127Module rec {
    pname = "packer-plugin-outscale";
    inherit version;

    src = fetchFromGitHub {
      owner = "outscale";
      repo = pname;
      rev = "v${version}";
      hash = "sha256-/Ku/l+YVYcoKpOHWhvrugLhtR38Og8DIWegtCvofQPs=";
    };

    vendorHash = "sha256-RVq/EIKgq/SfyjzsQ/R0XkXr9PjCck+L4p9uXqi/T2I=";

    env.CGO_ENABLED = 0;

    ldflags = [
      "-s"
      "-w"
      "-X github.com/outscale/packer-plugin-outscale/version.Version=${version}"
      "-X github.com/outscale/packer-plugin-outscale/version.VersionPrerelease="
    ];

    doCheck = false;

    postFixup = ''
      mv "$out/bin/${pname}" "$out/bin/${binName}"
      sha256sum "$out/bin/${binName}" | cut -d' ' -f1 > "$out/bin/${binName}_SHA256SUM"
    '';

    passthru = {
      pluginPath = "github.com/outscale/outscale/${binName}";
    };

    meta = {
      description = "Packer plugin for Outscale OMI Builder";
      homepage = "https://github.com/outscale/packer-plugin-outscale/";
      changelog = "https://github.com/outscale/packer-plugin-outscale/blob/${src.rev}/CHANGELOG.md";
      license = lib.licenses.mpl20;
      maintainers = with lib.maintainers; [];
      mainProgram = binName;
    };
  }
