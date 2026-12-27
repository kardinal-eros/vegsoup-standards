# Turboveg species list

`c europe.csv` is a species list for Central Europe from the Turboveg data base system, exported to csv. It has 12601 names, 264 of them synonyms, and is separated with semicolon. The version of the original list is not documented here.

## Meaning of columns

| column | meaning |
| --- | --- |
| **SPECIES_NR** | number of the name |
| **LETTERCODE** | code with seven letters, *not* the `abbr` of the [Austrian standard list 2008](../austrian%20standard%20list%202008) |
| **SHORTNAME** | shortened name |
| **ABBREVIAT** | full scientific name (the column name is given by Turboveg) |
| **NATIVENAME** | vernacular name, empty |
| **AUTHOR** | author, empty |
| **SYNONYM** | `WAHR` (true) for synonyms, otherwise `FALSCH` (false) |
| **VALID_NR** | `SPECIES_NR` of the accepted name. Identical to `SPECIES_NR` if the name is not a synonym |

**Modification**: `subsp.` was changed to `ssp.` in the names.
