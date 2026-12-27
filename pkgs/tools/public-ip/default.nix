{
  lib,
  writeShellApplication,
  curl,
}:

writeShellApplication {
  name = "public-ip";
  runtimeInputs = [
    curl
  ];
  text = builtins.readFile ./bin.sh;
  meta = {
    description = "Get your public IP address via ifconfig.co";
    mainProgram = "public-ip";
  };
}