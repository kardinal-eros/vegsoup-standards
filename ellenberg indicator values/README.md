# Ellenberg indicator values

CSV version of the Ellenberg indicator values prepared by Milan Chytrý for the [JUICE](https://www.sci.muni.cz/botany/juice/?idm=10) software.

For Austria, see the more recent values of [Karrer et al. (2024)](../ellenberg%20indicator%20values%20austria), which are used in the Austrian standard list 2008.

| file | content |
| --- | --- |
| `ellenberg indicator values.txt` | original file with columns of fixed width (`ell_MC05.txt`) |
| `ellenberg indicator values.csv` | the same 2741 taxa, separated with comma |
| `make.R` | converts the txt file to the csv file |

The original file was available from `https://www.sci.muni.cz/botany/juice/ell_MC05.txt`. This link no longer works (checked 2026-12-27).

## Meaning of columns

| column | meaning |
| --- | --- |
| **id** | identifier of the source |
| **taxon** | scientific name |
| **l** | light |
| **t** | temperature |
| **k** | continentality |
| **f** | moisture |
| **r** | soil reaction |
| **n** | nutrients |

`x` stands for indifferent and `-` for a missing value.
