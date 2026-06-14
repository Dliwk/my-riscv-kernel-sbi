{
  description = "Linux kernel development for RISC-V";

  inputs = {
    nixpkgs.url = "nixpkgs";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };

        crossPkgs = pkgs.pkgsCross.riscv64;
        crossCC = crossPkgs.buildPackages.gcc;
        crossBinutils = crossPkgs.buildPackages.binutils;

        appCC = pkgs.pkgsCross.riscv64-musl.buildPackages.gcc;

        linux_make = pkgs.writeShellScriptBin "linux_make"
          ''exec make -C linux ARCH=riscv CROSS_COMPILE=riscv64-unknown-linux-gnu- "$@"'';
      in
      {
        devShells.default = pkgs.mkShell {
          CROSS_COMPILE = "riscv64-unknown-linux-gnu-";
          APP_CC = "riscv64-unknown-linux-musl-gcc";
          ARCH = "riscv";

          nativeBuildInputs = with pkgs; [
            crossCC
            crossBinutils
            appCC
            linux_make

            qemu

            gnumake
            bc
            bison
            flex
            perl
            gawk
            openssl
            elfutils
            ncurses
            pkg-config
            cpio
            kmod
            lz4
            xz
            gzip
            python3

            gdb
            dtc
            bear
          ];

          shellHook = ''
            echo "RISC-V kernel dev shell"
            echo "  ARCH=$ARCH  CROSS_COMPILE=$CROSS_COMPILE"
            echo "  qemu-system-riscv64: $(command -v qemu-system-riscv64)"
            echo "  gdb: $(command -v gdb)"
          '';
        };
      });
}
