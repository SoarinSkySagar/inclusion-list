# Package

version       = "0.1.0"
author        = "Sagar Rana"
description   = "A rough implementation of inclusion lists defined in EIP-7805 (FOCIL)"
license       = "MIT"
srcDir        = "src"
bin           = @["main"]


# Dependencies

requires "nim >= 2.2.10"
requires "nimcrypto"
requires "ssz_serialization"