{
  lib,
  writeShellApplication
}:

writeShellApplication {
  name = "public-ip";
  runtimeInputs = [
  ];
  text = builtins.readFile ./bin.sh;
  meta = {
    description = "Get your public IP address via ifconfig.co";
    mainProgram = "public-ip";
  };
}