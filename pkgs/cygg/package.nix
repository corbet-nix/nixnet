# SPDX-License-Identifier: MIT OR Apache-2.0
# pkgs/cygg/package.nix
#
# cygg, the gateway failover agent: the released static binary of cygg (corbet-infra/chqt, tag cygg-v<version>), fetched by version and checksum; nothing is compiled here.
# The same release carries our Yggdrasil-ng build (pkgs/yggdrasil-ng/package.nix). To move to a new release, change `version` and the hashes of
# both packages together, or this one alone when the mesh files of the release are the same ones (0.3.1), so that no node restarts for nothing: each hash is the release's SHA256SUMS line for the asset, as SRI (`nix hash convert --hash-algo sha256 --to sri <hex>`).
{ lib, stdenvNoCC, fetchurl }:
let
  version = "0.3.1";
  target = "x86_64-unknown-linux-musl";
in
stdenvNoCC.mkDerivation {
  pname = "cygg";
  inherit version;

  src = fetchurl {
    url = "https://git.corbet.ch/corbet-infra/chqt/releases/download/cygg-v${version}/cygg-v${version}-${target}";
    hash = "sha256-gNhllgMnzZBCt61RBqU0rhf17beElgBlC6X4l35igLo=";
  };

  dontUnpack = true;
  dontBuild = true;
  # the binary stays byte-identical to the release (static: nothing to patch, already stripped)
  dontFixup = true;

  installPhase = ''
    runHook preInstall
    install -Dm755 $src $out/bin/cygg
    runHook postInstall
  '';

  meta = {
    description = "Gateway failover agent for routed networks in a Yggdrasil-ng mesh (the released binary)";
    homepage = "https://forge.corbet.ch/corbet-infra/chqt";
    license = with lib.licenses; [ mit asl20 ];
    mainProgram = "cygg";
    platforms = [ "x86_64-linux" ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
}
