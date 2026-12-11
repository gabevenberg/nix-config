{pkgs, ...}: {
  imports = [
    ./terminal.nix
    ../../configs/home-manager/nushell
  ];

  home.packages = with pkgs; [
    zig
    go-jsonnet
    typst
    go
    (luajit.withPackages (ps:
      with ps; [
        fennel
        readline
      ]))
    # steel
    rustup
    rust-script
    ruff
    uv
    python3
    python3Packages.ipython
    clang
    shellcheck
    # dhall
    # scbl
    # roswell
    # guile
    # janet
    (fork.janet.withPackages (ps:
      with ps; [
        spork
      ]))
    # racket
    # ghc
    uiua
  ];
  # broken on aarch64-darwin.
  # ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [gforth];

  wrappers.neovim.enable = true;
  wrappers.neovim.settings.minimal = false;

  home.sessionVariables.EDITOR = "nvim";
}
