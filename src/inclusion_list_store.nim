import types
import inclusion_list

import std/[tables, sets]
import ssz_serialization

type InclusionListStore* = object
    inclusion_lists*: Table[Eth2Digest, Table[Eth2Digest, InclusionList]]
    inclusion_list_timeliness*: Table[Eth2Digest, bool]
    equivocators*: Table[Eth2Digest, HashSet[ValidatorIndex]]