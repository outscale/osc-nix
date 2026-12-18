{
  lib,
  buildGo127Module,
  fetchFromGitHub,
}:
buildGo127Module rec {
  pname = "terraform-provider-outscale";
  version = "1.10.0";

  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "outscale";
    repo = "terraform-provider-outscale";
    rev = "v${version}";
    hash = "sha256-eRKcerk1xzTvCo1vlO0xZpbTMWhuTO2ziqy4wh5wlFM=";
  };

  vendorHash = "sha256-U+AHf1BBjYU9MSr2JvODI6uUmAM0/lxJVfbOHe5Edd4=";
  subPackages = ["."];

  env.CGO_ENABLED = 0;

  ldflags = [
    "-s"
    "-w"
    "-X main.version=${version}"
  ];

  # Move the provider to libexec
  postInstall = ''
    dir=$out/libexec/terraform-providers/registry.terraform.io/outscale/outscale/${version}/''${GOOS}_''${GOARCH}
    mkdir -p "$dir"
    mv $out/bin/* "$dir/terraform-provider-outscale_${version}"
    rmdir $out/bin
  '';

  doCheck = false;

  meta = {
    description = "Terraform provider for managing OUTSCALE resources";
    homepage = "https://registry.terraform.io/providers/outscale/outscale/latest/docs";
    changelog = "https://github.com/outscale/terraform-provider-outscale/blob/${src.rev}/CHANGELOG.md";
    license = lib.licenses.mpl20;
    maintainers = with lib.maintainers; [];
    mainProgram = "terraform-provider-outscale";
  };
}
