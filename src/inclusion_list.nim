import types
import constants

import ssz_serialization/types

type
    InclusionList* = object
        slot*: Slot
        validator_index*: uint64
        inclusion_list_committee_root*: Eth2Digest
        transactions*: List[Transaction, Limit MAX_TRANSACTIONS_PER_PAYLOAD]

    SignedInclusionList* = object
        message*: InclusionList
        signature*: ValidatorSig