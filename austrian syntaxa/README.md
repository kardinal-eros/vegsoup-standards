# Austrian syntaxa

Two lists of the syntaxa of Austria. For an up-to-date list of alliances see `evc1 alliances austria.csv` in [vegetation of europe](../vegetation%20of%20europe).

## List 1: classes to alliances

`austrian syntaxa.csv` was taken from the Turboveg reference list (`syntax.dbf`, version 2010-06-25, supplied by Wolfgang Willner, Vienna). It has 305 entries, no associations, and is separated with semicolon.

| column | meaning |
| --- | --- |
| **syntaxon** | name without author |
| **tv.code** | Turboveg code. The code of a syntaxon starts with the code of the higher unit (`1` class, `11` order, `111` alliance; classes from 10 on have two digits). Codes starting with `99` are informal groups |

## List 2: classes to associations

This list was added in 2014. Its source is not documented here.

| file | content |
| --- | --- |
| `austrian syntaxa 2.csv` | 37 classes, 79 orders, 171 alliances, 14 suballiances, and 820 associations, one name without rank (*Cylamini-Abietetum*). Separated with tab |
| `austrian syntaxa 2.txt` | the same list for reading, with a rank in front of each name (`clas`, `orde`, `alli`, `suba`, `asso`) |
| `austrian associations.txt` | names of the 820 associations only |
| `Maintain.R` | makes `austrian syntaxa 2.txt` from `austrian syntaxa 2.csv` |

Columns of `austrian syntaxa 2.csv`:

| column | meaning |
| --- | --- |
| **name** | name of the syntaxon |
| **author** | author, mostly empty |
| **association**, **suballiance**, **alliance**, **order**, **class** | `TRUE` for the rank of the syntaxon, otherwise `FALSE` |
