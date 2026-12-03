_final: prev: {
  stdenv = prev.stdenvAdapters.overrideMkDerivationArgs (
    args:
    let
      oldEnv = args.env or { };
    in
    {
      dontStrip = true;
      env = oldEnv // {
        NIX_CFLAGS_COMPILE = toString (oldEnv.NIX_CFLAGS_COMPILE or "") + " -g";
        NIX_RUSTFLAGS = toString (oldEnv.NIX_RUSTFLAGS or "") + " -C debuginfo=2 -C strip=none";
      };
    }
  ) prev.stdenv;
}
