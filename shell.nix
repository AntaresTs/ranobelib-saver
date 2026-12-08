{ pkgs ? import <nixpkgs> {} }:

let
  llvm = pkgs.llvmPackages_18;
in
pkgs.mkShell {
    packages = with pkgs; [
        gdb
        gcc
        gnumake
        cmake
        libcpr          # Analog requests
        nlohmann_json   # For work with json
        curl
        jclang
        llvm.clang-tools
        pkg-config
    ];

    shellHook = ''
        echo Cpp environment is active!
        # Убедимся, что clang-tidy из clang-tools имеет приоритет в PATH
        export PATH="${llvm.clang-tools}/bin:$PATH"
    '';
}
