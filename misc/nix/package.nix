{
  llvmPackages,
  cmake,
  ninja,
  musl,
  boehmgc,
  libucontext,
  pkg-config,
}:

llvmPackages.stdenv.mkDerivation (finalAttrs: {
  pname = "program";
  version = "1.0.0";

  src = ../../.;

  nativeBuildInputs = [
    llvmPackages.clang
    cmake
    ninja
    pkg-config
  ];

  buildInputs = [
    boehmgc
    libucontext
    musl
  ];
})
