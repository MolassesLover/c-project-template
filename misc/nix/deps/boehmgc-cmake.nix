{
  llvmPackages,
  cmake,
  ninja,
  musl,
  lib,
  fetchFromGitHub,
  pkg-config,
  libucontext,
}:

llvmPackages.stdenv.mkDerivation (finalAttrs: {
  pname = "boehmgc-cmake";
  version = "8.2.12";

  src = fetchFromGitHub {
    owner = "bdwgc";
    repo = "bdwgc";
    rev = "v${finalAttrs.version}";
    hash = "sha256-5yeAB5Y92YjOutwRXBJkMxoOLkmzmqIJs4PirKX89fE=";
  };

  patches = [ ./CMakeLists.txt.diff ];

  nativeBuildInputs = [
    llvmPackages.clang
    cmake
    ninja
    pkg-config
  ];

  buildInputs = [
    libucontext
    musl
  ];

  cmakeFlags = [
    "-D GC_BUILD_SHARED_LIBS=OFF"
  ];
})
