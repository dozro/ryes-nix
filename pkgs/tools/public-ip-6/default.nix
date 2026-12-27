{
  lib,
  writeShellApplication,
  curl,
}:

writeShellApplication {
  name = "public-ip-6";
  runtimeInputs = [
    curl
  ];
  text = builtins.readFile ./bin.sh;
  meta = {
    description = "Get your public IPv6 address via ifconfig.co";
    mainProgram = "public-ip-6";
  };
}