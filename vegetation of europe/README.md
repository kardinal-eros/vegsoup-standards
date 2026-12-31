# Vegetation of Europe and EuroVegChecklist

Classes, orders, alliances, and diagnostic species of the EuroVegChecklist (EVC, Mucina et al. 2016), the occurrence of the alliances in Austria, and the link to the [Austrian standard list 2008](../austrian%20standard%20list%202008) used in the [vegsoup-data](https://github.com/kardinal-eros/vegsoup-data) repository.

**In short**: use `evc1 alliances austria.csv` for alliances occurring in Austria, `evc1 classes.csv` for the names of class codes, and `evc1 species.csv` for diagnostic species.

## File names

EuroVegChecklist has three parts (Mucina et al. 2016): **EVC1** for vegetation dominated by vascular plants, **EVC2** for bryophyte and lichen vegetation, and **EVC3** for algal vegetation. The number is not a version.

- `evc1 …` contains vegetation dominated by vascular plants only.
- `evc …` contains all three parts.
- `v4` is the version of the checklist.

## Overview

| file | content | rows |
| --- | --- | --- |
| **Syntaxa** | | |
| `evc1 classes.csv` | codes and names of classes | 109 |
| `evc alliances.csv` | classes, orders, and alliances with verbal diagnosis | 1825 |
| `evc alliances bergmeier2020.csv` | the same with German names | 1825 |
| `evc alliances v4.xlsx` | EuroVegChecklist version 4 | |
| `evc1 alliances preislerova2022.xlsx` | occurrence of alliances in Europe | |
| `evc1 alliances austria.csv` | **alliances occurring in Austria** | 229 |
| **Species** | | |
| `evc1 species original.csv` | diagnostic species of classes, original data | 15714 |
| `evc1 species.csv` | the same with one row per taxon, without class `CRU`, which is not part of version 4 | 13230 |
| `taxon2standard.csv` | links the names of the standard list to `evc1 species.csv` | 4071 |
| **Scripts** | | |
| `MergeEVC1AlliancesAustria.R` | makes `evc1 alliances austria.csv` | |
| `MergeEVC1Species.R` | joins the species with the standard list | |

The [current list](../austrian%20standard%20list%202008) contains the classes in `evc.class.code`.

## Alliances occurring in Austria

`evc1 alliances austria.csv` contains 229 alliances of 52 classes, 213 of them verified and 16 uncertain. It covers the territorial units *Austria Alps* and *Austria Continental*.

| column | meaning |
| --- | --- |
| **syntaxon** | code of version 4 (`AB02A`) |
| **evc.code** | EVC code (`KOB-02A`) |
| **class.code**, **class** | code and name of the class |
| **order.code**, **order** | code and name of the order |
| **alliance** | name without author |
| **alliance.author** | name with author |
| **german.name** | German name after Bergmeier (2020), missing for 45 alliances |
| **aut.alps**, **aut.continental** | occurrence in the unit: `1` verified, `U` uncertain, empty absent |
| **aut.status** | `verified` if at least one unit is `1`, otherwise `uncertain` |
| **in.checklist** | `TRUE` if the alliance is part of version 4 |
| **verbal.diagnosis** | description in English |

The file joins `evc1 alliances preislerova2022.xlsx` with `evc alliances v4.xlsx` and `evc alliances bergmeier2020.csv` by EVC code. Names, authors, classes, orders, and verbal diagnoses follow EuroVegChecklist version 4. The distribution data match version 3. The changes in version 4 (new Caucasian units, renamed Mediterranean units) do not affect alliances occurring in Austria.

*Sphagno baltici-Trichophorion cespitosi* (`OXY-02C`) occurs in Austria but is missing in `evc alliances.csv`.

## Classes and alliances of Europe

**`evc1 classes.csv`** has the columns `evc.class.code` and `name`. The codes are the ones used in `evc.class.code` of the standard list.

**`evc alliances.csv`** has the columns `Syntaxon`, `EVCcode`, `Name`, and `VerbalDiagnosis`. It was downloaded from `https://www.synbiosys.alterra.nl/evc/Docs/EuropeanVegetationClassification.csv`. This link no longer works (checked 2026-12-27).

**`evc alliances bergmeier2020.csv`** adds the columns `GermanName` and `GermanNameSource`. The 233 German names follow Bergmeier (2020), Beilage S1.

**`evc alliances v4.xlsx`** is version 4 (2025-06-12): classes, orders, and alliances according to Mucina et al. (2016) with updates approved by the European Vegetation Classification Committee. It has codes such as `AA01A (PAP-01A)`, names and authors of the original checklist and of version 4, and verbal diagnoses. Renamed from `List_of_European_vegetation_units_version_4.xlsx` ([FloraVeg.EU](https://floraveg.eu/download/)).

**`evc1 alliances preislerova2022.xlsx`** gives the occurrence of 1115 alliances of vascular plant vegetation (EVC1) in 82 European territorial units (`1` verified, `U` uncertain, empty absent). Data version 2 (2024-06-12), matching EuroVegChecklist version 3. Renamed from `Distribution-maps-of-vegetation-alliances-in-Europe_ver-2_2024-06-12_database.xlsx` ([Zenodo](https://zenodo.org/records/11580949)).

## Diagnostic species

**`evc1 species original.csv`** is the EuroVegSpeciesList 1 (ESL1), the list of diagnostic species of the classes dominated by vascular plants ([Mucina et al. 2016, supporting information](https://onlinelibrary.wiley.com/action/downloadSupplement?doi=10.1111%2Favsc.12257&file=avsc12257-sup-0007-AppendixS6-ESL1.csv)). It has one row per species and class. The nomenclature follows the Euro+Med PlantBase.

**`evc1 species.csv`** has one row per taxon. The classes are joined with `+` in `evc.class.code` (`FAG+PIC`).

**`taxon2standard.csv`** links the names of the standard list (`taxon`) to the names in `evc1 species.csv` (`evc.taxon`). `evc.taxon` is empty if there is no match, 3327 names are linked. Some names in `taxon` are older than the current standard list, mainly those of bryophytes.

Some assignments are ambiguous, and infraspecific taxa needed decisions:

| standard list | EuroVegChecklist |
| --- | --- |
| *Najas marina* s.lat., ssp. *intermedia*, ssp. *marina* | *Najas marina* |
| *Ononis spinosa* s.lat. | not linked |
| *Ononis spinosa* ssp. *austriaca* | *Ononis spinosa* subsp. *austriaca* |
| *Pimpinella saxifraga* ssp. *nigra* | *Pimpinella nigra* |

## References

E Bergmeier (2020). *Die Vegetation Deutschlands – eine vergleichende Übersicht der Klassen, Ordnungen und Verbände auf Grundlage der EuroVegChecklist*. Tuexenia 40: 19–32.

L Mucina et al. (2016). *Vegetation of Europe: Hierarchical floristic classification system of vascular plant, bryophyte, lichen, and algal communities*. Applied Vegetation Science 19 (Suppl. 1): 3–264. [doi:10.1111/avsc.12257](https://doi.org/10.1111/avsc.12257)

Z Preislerová, B Jiménez-Alfaro, L Mucina, et al. (2022). *Distribution maps of vegetation alliances in Europe*. Applied Vegetation Science 25: e12642. [doi:10.1111/avsc.12642](https://doi.org/10.1111/avsc.12642)
