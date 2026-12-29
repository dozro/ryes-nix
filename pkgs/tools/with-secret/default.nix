{
  lib,
  writeShellApplication
}:

writeShellApplication {
  name = "with-secret";
  runtimeInputs = [
  ];
  text = builtins.readFile ./bin.sh;
  meta = {
    description = "meows at you";
    mainProgram = "with-secret";
  };
}