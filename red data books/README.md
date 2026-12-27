# Red data books

Red lists of plants for Austria and the states of Salzburg and Upper Austria. All files are separated with semicolon.

| file | region | group | rows |
| --- | --- | --- | --- |
| `red list vascular plants schratt-ehrendorfer 2022.csv` | Austria | vascular plants | 3877 |
| `~red list vascular plants schratt-ehrendorfer 2022.csv` | Austria | the same list with symbols decoded (see below) | 3877 |
| `red list vascular plants hohla 2009.csv` | Upper Austria | vascular plants | 3324 |
| `red list vascular plants wittmann 1996.csv` | Salzburg | mainly vascular plants, some bryophytes and lichens | 979 |
| `red list byrophtes austria Niklfeld 1999.csv` | Austria | bryophytes | 542 |

The standard list itself has had no red list columns since October 2023.

## Link to the Austrian standard list 2008

The names are the ones of the sources. The column `abbr` links them to the [Austrian standard list 2008](../austrian%20standard%20list%202008). It is empty if no taxon was assigned.

| list | rows | with `abbr` |
| --- | --- | --- |
| Schratt-Ehrendorfer et al. 2022 | 3877 | 2910 |
| Hohla et al. 2009 | 3324 | 3322 |
| Wittmann et al. 1996 | 979 | 833 |
| Niklfeld 1999 | 542 | no column `abbr` |

- `match` (Schratt-Ehrendorfer and Hohla) tells how the taxon was found, e.g. `exact`, `qualifier` (differs in *s.lat.* or *s.str.*), or `genus synonym`.
- Schratt-Ehrendorfer et al. have 3857 taxa. For 19 of them a row was repeated because they correspond to more than one taxon of the standard list. These 20 rows are marked with `duplicate` in `match`.
- In Wittmann et al. the same `abbr` can occur in two rows, usually for a species and its only subspecies.

```r
x <- read.csv2("../austrian standard list 2008/austrian standard list 2008.csv", colClasses = "character")
y <- read.csv2("red list vascular plants hohla 2009.csv", colClasses = "character")
x$rl <- y$rl[match(x$abbr, y$abbr)]
```

The explanations below were partly inferred from the content of the files. The publications are authoritative.

## Schratt-Ehrendorfer et al. 2022

| column | meaning |
| --- | --- |
| **taxon** | scientific name |
| **rl** | red list category for Austria |
| **a**, **b**, **r** | ratings the category is based on, see publication |
| **rl.al** | category for the Alps |
| **rl.bm** | category for the Bohemian Massif |
| **rl.nv** | category for the northern foreland of the Alps |
| **rl.sv** | category for the southeastern foreland of the Alps |
| **rl.pa** | category for the Pannonian region |
| **o.v**, **o.nt**, **o.ot**, **o.s**, **o.k**, **o.st**, **o.o**, **o.n**, **o.w**, **o.b** | occurrence in Vorarlberg, North Tyrol, East Tyrol, Salzburg, Carinthia, Styria, Upper Austria, Lower Austria, Vienna, and Burgenland |
| **responsibility** | responsibility of Austria for the taxon, see publication |
| **distribution** | general distribution |
| **lifeform** | life form, see publication |
| **abbr**, **match** | link to the standard list (see above) |

Categories in `rl`:

| code | meaning |
| --- | --- |
| `RE` | regionally extinct |
| `CR` | critically endangered |
| `EN` | endangered |
| `VU` | vulnerable |
| `G` | threatened, extent unknown |
| `NT` | near threatened |
| `LC` | least concern |
| `DD` | data deficient |
| `n` | not native |

The symbols of the publication are replaced in the decoded file (`~red list …`):

| symbol | columns | decoded as |
| --- | --- | --- |
| `●` | `rl.al` to `rl.pa` | the category given in `rl` |
| `●` | `o.v` to `o.b` | `#` |
| `†` | all | `+` |

| script | purpose |
| --- | --- |
| `makeSchrattEhrendorfer2022.R` | makes the decoded file |
| `linktaxaSchrattEhrendorfer2022.R` | searches for matching names in the standard list |

## Wittmann et al. 1996

| column | meaning |
| --- | --- |
| **taxon** | scientific name |
| **vernacular.name** | German name |
| **law.s** | legal protection in the state of Salzburg (codes `1` to `5`) |
| **rl.s** | red list category for the state of Salzburg |
| **remarks** | deviating category in parts of the state |
| **abbr** | link to the standard list (see above) |

Categories in `rl.s`: `0` extinct or missing, `1` threatened with extinction, `2` highly threatened, `3` threatened, `4` potentially threatened, `5` category differs regionally (see `remarks`). The field is empty for 227 taxa, all of them protected by law.

## Hohla et al. 2009

| column | meaning |
| --- | --- |
| **taxon** | scientific name |
| **vernacular.name** | German name |
| **unclear** | `*` for 198 taxa, meaning not documented |
| **fs** | floristic status, see publication (`I` native, codes with `N` not native) |
| **rl** | red list category for Upper Austria |
| **bm.a**, **bm.b**, **bm.c**, **rl.bm** | ratings and category for the Bohemian Massif |
| **av.a**, **av.b**, **av.c**, **rl.av** | ratings and category for the foreland of the Alps |
| **al.a**, **al.b**, **al.c**, **rl.al** | ratings and category for the Alps |
| **rl.97** | former red list category of 1997 |
| **s** | legal protection |
| **e** | endemic of Austria (`E` strict endemic, `S` subendemic) |
| **i**, **biotope**, **k** | codes, see publication |
| **page** | page in the publication |
| **abbr**, **match** | link to the standard list (see above) |

## Niklfeld 1999

| column | meaning |
| --- | --- |
| **taxon** | scientific name |
| **rl.a** | red list category for Austria (`0` to `4` as above). `r:` introduces a regional category, `-` stands for not threatened in Austria as a whole |

## References

M Hohla, O Stöhr, G Brandstätter, et al. (2009). *Katalog und Rote Liste der Gefäßpflanzen Oberösterreichs*. Stapfia 91: 1–324. Biologiezentrum der Oberösterreichischen Landesmuseen, Linz.

H Niklfeld (editor, 1999). *Rote Listen gefährdeter Pflanzen Österreichs*, 2nd edition. Grüne Reihe 10, Bundesministerium für Umwelt, Jugend und Familie. Austria Medien Service, Graz.

L Schratt-Ehrendorfer, H Niklfeld, C Schröck, and O Stöhr (editors, 2022). [*Rote Liste der Farn- und Blütenpflanzen Österreichs*](https://www.zobodat.at/publikation_volumes.php?id=69999), 3rd edition. Stapfia 114: 1–357.

H Wittmann, P Pilsl, G Nowotny, et al. (1996). *Rote Liste gefährdeter Farn- und Blütenpflanzen des Bundeslandes Salzburg*. Naturschutzbeiträge 8/96, Amt der Salzburger Landesregierung, Salzburg.
