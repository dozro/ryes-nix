{
  lib,
  writeShellApplication
}:

writeShellApplication {
  name = "meow";
  runtimeInputs = [
  ];
  text = builtins.readFile ./bin.sh;
  meta = {
    description = "meows at you";
    mainProgram = "meow";
  };
}