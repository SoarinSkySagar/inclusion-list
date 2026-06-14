import constants

import ssz_serialization/types
import nimcrypto/hash

const RawSigSize* = 96

type
    Slot* = distinct uint64

    Eth2Digest* = MDigest[32 * 8]

    Transaction* = List[byte, Limit MAX_BYTES_PER_TRANSACTION]

    ValidatorSig* = object
        blob* {.align: 16.}: array[RawSigSize, byte]

    ValidatorIndex* = distinct uint32