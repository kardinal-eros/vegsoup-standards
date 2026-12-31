# Austrian standard list 2008

A work-in-progress list of vascular plants, bryophytes, and lichens for Austria (and neighbouring countries in the Eastern Alps). It is meant to be extended and modified as needed. The taxonomic concept is based on the perspective of Austrian taxonomic authorities (see [below](#species-concepts)).

<img src="README.png" alt="Vegsoup" width="400">

## At a glance

| `level` | taxa | with indicator values | with EuroVegChecklist class |
| --- | --- | --- | --- |
| `vascular plants` | 4184 | 3652 | 3164 |
| `bryophytes` | 1247 | 22 | 163 |
| `lichen` | 333 | – | 42 |
| others (algae, fungi, morphospecies such as *acrocarp mosses*, and `null null` for *no organism present*) | 15 | – | – |
| **total** | **5779** | **3674** | **3369** |

(as of December 2026)

| file | content |
| --- | --- |
| `austrian standard list 2008.csv` | the list, separated with semicolon, UTF-8 |
| `TestForUniqueAbbr.R` | prints duplicated entries in the columns `abbr` and `taxon`. There should be none |
| `changes.md` | taxa scheduled for revision (2020) |

```r
x <- read.csv2("austrian standard list 2008.csv", colClasses = "character")
```

## Meaning of columns

| column | meaning |
| --- | --- |
| **level** | group of organisms (see above) |
| **family** | family. For vascular plants based on The Plant List, queried by genus. All lichens of a genus have the same family (GBIF and Catalogue of Life) |
| **abbr** | abbreviation, the primary key ([see below](#abbreviations)) |
| **taxon** | scientific name without author |
| **eiv.l** | indicator value for light |
| **eiv.t** | indicator value for temperature |
| **eiv.k** | indicator value for continentality |
| **eiv.f** | indicator value for moisture |
| **eiv.r** | indicator value for soil reaction |
| **eiv.n** | indicator value for nutrients |
| **eiv.source** | source of the indicator values |
| **eiv.comment** | remarks on the indicator values, mostly the name used in the source |
| **authority** | species concept (*sensu Fischer et al. 2008*) or author of the name |
| **synonyms** | some common synonyms (very scrappy) and former names of bryophytes |
| **vernacular.name** | German name according to Fischer et al. (2008) |
| **evc.taxon** | matched name in the [EuroVegChecklist](../vegetation%20of%20europe). `add-hoc` marks a class assigned by hand |
| **evc.class.code** | class(es) the taxon is diagnostic for in the [EuroVegChecklist](../vegetation%20of%20europe), joined with `+` (`FAG+PIC`) |

## Species concepts

Concerning vascular plants, we stick to the species concept of Fischer et al. (2008).
Currently, the list contains all vascular plant taxa known to occur in Upper Austria based on the checklist of Hohla et al. (2009), plus several species from the remaining states of Austria (mainly Salzburg, Carinthia, Tyrol, and Lower Austria).
The taxonomy of lichens follows Türk & Hafellner (2010).
Bryophytes are treated according to the [Checklist of Austrian Bryophytes](https://moose.univie.ac.at) (Zechmeister et al. 2026), see [here](../austrian%20bryophytes%20checklist%202026) for a copy.
Taxa of this checklist missing from the list were added. Former names are given in the column `synonyms`.
The species concept for taxa of any group that does not occur in Austria follows The Plant List (no longer online, superseded by [World Flora Online](https://www.worldfloraonline.org)).
If present, we use the subspecific rank of a species regardless if this taxon is monospecific for Austria (cp. Jansen and Dengler, 2010).
As an example, we treat *Silene latifolia* as *Silene latifolia* ssp. *alba* as to differentiate it against other infraspecific taxa (e.g. *Silene latifolia* ssp. *divaricata*).
Note, Fischer et al. 2008 is not overly consistent in using *s.str.* (sensu stricto).
We use the full subspecific epithet with the nominate subspecies instead of using *s.str.*
Species aggregates are interpreted as defined in the »Ehrendorfer list« (Guttermann & Niklfeld, 1973).

## Abbreviations

**abbr** (abbreviation) is the primary key to query against this list (see the [vegsoup-data](https://github.com/kardinal-eros/vegsoup-data) repository).  

There is a long tradition in biodiversity data sets to use a letter code instead of nondescript numbers (e.g. CEP-names of Cornell Ecology Programs).
The general algorithm applied here to construct unique character strings for each taxon is as follows: Take the first four letters of the genus and species (*Bellis perennis* equals `bell pere`).
If there is a subspecific taxon, pad the 4 + 4 code with the first four letters of the subspecific epithet, resulting in a 4 + 4 + 4 code (*Dactylis glomerata* ssp. *glomerata* equals `dact glom glom`).
Note, we do not code the type of subspecific rank here (in the previous example, a subspecies).
In order to prevent overlaps for some taxa (e.g. *Galeopsis speciosa* and *Galeopsis* sp.), we use `spec ies` instead of `spec` for taxa that are determined only at the level of genus.
In some rare cases, the genus has to be extended by another four letters (in this case, the last four letters of the genus) to make it unique.
Consider the following two species as an example. *Euphorbia* sp. `euph rbia spec ies` versus *Euphrasia* sp. `euph asia spec ies`.
The abbreviation is kept if a bryophyte got a new name in the checklist of 2026 (*Exsertotheca crispa*, formerly *Neckera crispa*, remains `neck cris`), so data sets stay valid.
Abbreviations are pure ASCII. Hybrids are therefore coded without `×` and like any other taxon (*Aconitum* × *cammarum* equals `acon camm`), and letters such as `ë` are replaced (*Aëthionema saxatile* equals `aeth saxa`).

| case | taxon | `abbr` |
| --- | --- | --- |
| species | *Bellis perennis* | `bell pere` |
| infraspecific taxon | *Dactylis glomerata* ssp. *glomerata* | `dact glom glom` |
| genus only | *Oedogonium* sp. | `oedo spec ies` |
| extended genus | *Euphorbia* sp. | `euph rbia spec ies` |
| hybrid | *Aconitum* × *cammarum* | `acon camm` |

## Indicator values

Most values were taken from [Karrer et al. (2024)](../ellenberg%20indicator%20values%20austria) (`Karrer2024` in `eiv.source`). Values of different sources are not mixed within a taxon.

| value | meaning |
| --- | --- |
| number | indicator value |
| `x` | indifferent. Also used for bimodal values, which are noted in `eiv.comment` |
| `-` | no value |
| `n.a.` | not applicable, mostly taxa determined only at the level of genus |

## Red list status

The list no longer contains red list status, legal protection, endemism, and alien status. These columns were dropped in October 2023. Red lists are now kept as separate files in [red data books](../red%20data%20books), most of them linked by `abbr`.

<details>
<summary>Meaning of the former columns</summary>

<br>

They are still present in an [older copy of the list](https://github.com/kardinal-eros/vegsoup-standards/blob/a3904f1826d8768b7d9e906fcd1d6f3168a21374/vegetation%20of%20europe/austrian%20standard%20list%202008%20evc1.csv), which was removed in December 2026 and is kept in the git history. The status for Upper Austria is a legacy of Hohla et al. (2009), supplied by M. Hohla, Reichersberg. The status for Salzburg follows Wittmann et al. (1996).

| column | meaning |
| --- | --- |
| **rl.aut** | red list status for Austria (incomplete) |
| **rl.sbg** | red list status for the state of Salzburg |
| **law.sbg** | legal protection in the state of Salzburg according to LGBl. Nr. 18/2001 |
| **rl.oö** | red list status for the state of Upper Austria |
| **rl.oö.bm** | regional status for the Bohemian Massif (Upper Austria) |
| **rl.oö.av** | regional status for the foreland of the Alps (Upper Austria) |
| **rl.oö.97** | former status of 1997 |
| **law.oö** | legal protection in the state of Upper Austria according to LGBl. Nr. 73/2003 |
| **endemic.aut** | endemic of Austria (`E` strict endemic, `S` subendemic) |
| **alien** | alien species |

Codes of `law.sbg`:

- **A**: Richtliniengeschützte Pflanzenarten im Land Salzburg
- **B**: Andere vollkommen geschützte Pflanzenarten im Land Salzburg
- **C**: Andere vollkommen geschützte Pflanzenarten im Bezirk Salzburg-Umgebung und in der Stadt Salzburg
- **D**: Teilweise geschützte Pflanzenarten in Salzburg

H Wittmann, P Pilsl, G Nowotny, et al. (1996). *Rote Liste gefährdeter Farn- und Blütenpflanzen des Bundeslandes Salzburg*. Naturschutzbeiträge 8/96, Amt der Salzburger Landesregierung, Salzburg.

LGBl Nr. 18/2001. *Verordnung der Salzburger Landesregierung vom 29. Jänner 2001 über den Schutz bestimmter wild wachsender Pflanzen in der freien Natur und den Schutz frei lebender Tierarten (Pflanzen- und Tierarten-Schutzverordnung)*

LGBl. Nr. 73/2003. *OÖ Artenschutzverordnung 2003* (idgF.)

</details>

## References

MA Fischer, K Oswald, and W Adler (2008). *Exkursionsflora für Österreich, Liechtenstein und Südtirol*, 3rd edition. Biologiezentrum der Oberösterreichischen Landesmuseen, Linz.

W Gutermann and H Niklfeld (1973). *Liste der Gefäßpflanzen Mitteleuropas*, volume 2 (Ehrendorfer, F editor). Gustav Fischer Verlag, Stuttgart.

M Hohla, O Stöhr, G Brandstätter, J Danner, W Diewald, F Essl, H Fiereder, F Grims, F Höglinger, G Kleesadl, A Kraml, F Lenglachner, A Lugmair, K Nadler, H Niklfeld, A Schmalzer, L Schratt-Ehrendorfer, C Schröck, M Strauch, and H Wittmann (2009). *Katalog und Rote Liste der Gefäßpflanzen Oberösterreichs*. In Stapfia, volume 91, pages 324. Biologiezentrum der Oberösterreichischen Landesmuseen.

F Jansen and J Dengler (2010). *Plant names in vegetation databases - a neglected source of bias*. Journal of Vegetation Science, 21(6):1179–1186.

G Karrer, C Berg, J Danihelka, et al. (2024). *Ökologische Zeigerwerte der Gefäßpflanzen Österreichs*. Stapfia 117: 1–146. [doi:10.2478/stapfia-2024-0001](https://doi.org/10.2478/stapfia-2024-0001)

L Mucina et al. (2016). *Vegetation of Europe: Hierarchical floristic classification system of vascular plant, bryophyte, lichen, and algal communities*. Applied Vegetation Science 19 (Suppl. 1): 3–264.

R Türk and J Hafellner (2010). *Nachtrag zur Bibliographie der Flechten in Österreich*. In Ehrendorfer, F (editor), Biosystematics and Ecology Series, volume 27. Austrian Academy of Sciences Press.

HG Zechmeister, H Köckinger, C Schröck, M Kropik, M Pöltl and C Berg (2026). [*Checklist of Austrian Bryophytes*](https://moose.univie.ac.at). University of Vienna, file dated 2026-08-23.
