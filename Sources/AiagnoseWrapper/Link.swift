// Intentionally empty.
//
// SPM binaryTargets cannot be a library product's sole content, so this shim target wraps
// `Aiagnose.xcframework` and carries its link settings (see Package.swift). SDKs
// import `Aiagnose`, the module vended by the binary, never this wrapper.
