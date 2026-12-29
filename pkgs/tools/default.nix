{ callPackage }: {
  public-ip = callPackage ./public-ip { };
  public-ip-6 = callPackage ./public-ip-6 { };
  git = callPackage ./git-tools { };
  with-secret = callPackage ./with-secret {};
}