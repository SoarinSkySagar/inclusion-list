import types
import constants
import inclusion_list

import std/[tables, sets]
import ssz_serialization

type InclusionListStore* = object
    inclusion_lists*: Table[Eth2Digest, Table[Eth2Digest, InclusionList]]
    inclusion_list_timeliness*: Table[Eth2Digest, bool]
    equivocators*: Table[Eth2Digest, HashSet[ValidatorIndex]]

proc get_inclusion_list_store*(): InclusionListStore =
    discard
    
proc process_inclusion_list*(
    store: InclusionListStore,
    inclusion_list: InclusionList,
    is_timely: bool
) = 
    discard


proc get_inclusion_list_transactions*(
    store: InclusionListStore,
    state: BeaconState,
    slot: Slot,
    is_timely: bool = true
): seq[Transaction] =
    discard

proc get_inclusion_list_bits*(
    store: InclusionListStore,
    state: BeaconState,
    slot: Slot,
    is_timely: bool = true
): BitArray[int(INCLUSION_LIST_COMMITTEE_SIZE)] =
    discard


proc is_inclusion_list_bits_inclusive*(
    store: InclusionListStore,
    state: BeaconState,
    slot: Slot,
    inclusion_list_bits: BitArray[int(INCLUSION_LIST_COMMITTEE_SIZE)],
    only_timely: bool = true,
): bool =
    discard