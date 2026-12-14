{
  lib,
  buildGo127Module,
  fetchFromGitHub,
}:
buildGo127Module rec {
  pname = "vault-plugin-secrets-outscale";
  version = "0.1.1";

  src = fetchFromGitHub {
    owner = "outscale";
    repo = pname;
    rev = "v${version}";
    hash = "sha256-Zchbonr73UEpYim1wZiuJjewXAQ40m8rh1xMoRaHL+Q";
  };

  vendorHash = "sha256-STjNihZet81b063GYudI0O+NKpCoUwLW4pmbyFpDM/g=";

  env.CGO_ENABLED = 0;

  ldflags = [
    "-s"
    "-w"
    "-X main.version=${version}"
  ];

  doCheck = false;

  meta = {
    description = "HashiCorp Vault Secrets Plugin for Outscale";
    homepage = "https://github.com/outscale/vault-plugin-secrets-outscale/";
    changelog = "https://github.com/outscale/terraform-provider-outscale/blob/${src.rev}/CHANGELOG.md";
    license = lib.licenses.mpl20;
    maintainers = with lib.maintainers; [];
    mainProgram = "terraform-provider-outscale";
  };
}
