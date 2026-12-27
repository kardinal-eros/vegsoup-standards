<img src="austrian%20standard%20list%202008/README.png" alt="Vegsoup" width="260" align="right">

# vegsoup-standards

Reference lists for vegetation and biodiversity data from Austria: taxa, syntaxa, ecological indicator values, and red lists. All lists are open to be extended and modified.

The central file is the [**Austrian standard list 2008**](austrian%20standard%20list%202008). Its column `abbr` is the key used by the data sets in the [vegsoup-data](https://github.com/kardinal-eros/vegsoup-data) repository. Most other folders hold sources that were, or can be, linked to this list.

<br clear="right">

## Contents

| folder | content | size |
| --- | --- | --- |
| [austrian standard list 2008](austrian%20standard%20list%202008) | vascular plants, bryophytes, and lichens of Austria with abbreviations, indicator values, and phytosociological classes | 5743 taxa |
| [austrian bryophytes checklist 2026](austrian%20bryophytes%20checklist%202026) | copy of the *Checklist of Austrian Bryophytes* (Zechmeister et al. 2026) | 1157 taxa |
| [ellenberg indicator values austria](ellenberg%20indicator%20values%20austria) | indicator values for Austria (Karrer et al. 2024) | 4902 taxa |
| [ellenberg indicator values](ellenberg%20indicator%20values) | Ellenberg indicator values as prepared for the JUICE software | 2741 taxa |
| [red data books](red%20data%20books) | red lists for Austria and the states of Salzburg and Upper Austria | 4 lists |
| [vegetation of europe](vegetation%20of%20europe) | EuroVegChecklist: classes, orders, alliances, and diagnostic species | 229 alliances for Austria |
| [austrian syntaxa](austrian%20syntaxa) | syntaxa of Austria from class to association | 1121 syntaxa |
| [turboveg](turboveg) | Central European species list of the Turboveg data base system | 12601 names |

## How the lists relate

```mermaid
flowchart LR
  B[austrian bryophytes<br>checklist 2026] -->|names of bryophytes| L
  K[karrer 2024] -->|eiv.l to eiv.n| L
  E[evc1 species] -->|via taxon2standard.csv| L
  L[<b>austrian standard<br>list 2008</b>] -->|abbr| D[vegsoup-data]
```

## File format

All files are encoded as UTF-8. The separator is not the same everywhere:

| separator | files | read in *R* with |
| --- | --- | --- |
| semicolon | `austrian standard list 2008.csv`, all files in `red data books`, `c europe.csv`, `austrian syntaxa.csv`, `austrian standard list 2008 evc1.csv` | `read.csv2()` |
| comma | all other csv files | `read.csv()` |
| tab | `austrian syntaxa 2.csv` | `read.delim()` |

```r
x <- read.csv2("austrian standard list 2008/austrian standard list 2008.csv",
	colClasses = "character")

x[x$abbr == "bell pere", c("taxon", "vernacular.name", "evc.class.code")]
```

Paths, file names, column names, and abbreviations are used by scripts and data sets outside of this repository. Please do not rename them without checking these.

## Citation and terms of use

Most lists were compiled from published sources. Please cite the original work, the references are given in the README of each folder (some folders also provide a `references.bib`). The copy of the bryophyte checklist has its own [terms of use](austrian%20bryophytes%20checklist%202026#terms-of-use).
