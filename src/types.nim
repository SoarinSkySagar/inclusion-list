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

    Epoch* = distinct uint64

    Gwei* = distinct uint64

    Validator* = object
        effective_balance*: Gwei
        activation_epoch*: Epoch
        exit_epoch*: Epoch

    BeaconState* = object
        slot*: Slot
        validators*: seq[Validator]
        randao_mixes*: array[EPOCHS_PER_HISTORICAL_VECTOR, Eth2Digest]