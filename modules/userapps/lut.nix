
final: prev: {
 lutris-unwrapped = prev.lutris-unwrapped.overrideAttrs (old: rec {
    version = "0.5.22";
    src = prev.fetchFromGitHub {
      owner = "lutris";
      repo = "lutris";
      rev = "v${version}";
      hash = "sha256-4mNknvfJQJEPZjQoNdKLQcW4CI93D6BUDPj8LtD940A=";
    };
  });
}

