# Ellenberg indicator values for Austria

CSV version of the ecological indicator values of the vascular plants of Austria by **Karrer et al. (2024)**.

- **File**: `karrer 2024.csv`, 4902 taxa, separated with comma
- **Source**: [supplementary material](https://sciendo.com/article/10.2478/stapfia-2024-0001?tab=related-materials) of the [original article](https://sciendo.com/article/10.2478/stapfia-2024-0001?tab=abstract)
- **Modifications**: the columns `FZ` and `S` were moved to the right side of the table, separated by an empty column

## Meaning of columns

| column | meaning | values |
| --- | --- | --- |
| **Taxon** | scientific name as used by Karrer et al. | |
| **L** | light | 1–9 |
| **T** | temperature | 1–9 |
| **K** | continentality | 1–9 |
| **F** | moisture | 1–12 |
| **R** | soil reaction | 1–9 |
| **N** | nutrients | 1–9 |
| **FZ** | addition to the moisture value | `~`, `=`, or empty |
| **S** | salinity | 0–9 |

In the columns `L` to `N`, `i` stands for indifferent and `b` for bimodal. In Ellenberg's system `~` marks indicators of changing moisture and `=` indicators of flooding. See the original article for the definition of the scales.

## Use in the Austrian standard list 2008

The values were transferred to the columns `eiv.l` to `eiv.n` of the [Austrian standard list 2008](../austrian%20standard%20list%202008) for 3614 taxa, marked with `Karrer2024` in `eiv.source`.

- `i` was changed to `x`.
- `b` was also changed to `x` and is noted in `eiv.comment`.
- If the taxon has another name in the source, `eiv.comment` gives this name (*as Elymus hispidus*).
- `FZ` and `S` were not transferred.

## Reference

G Karrer, C Berg, J Danihelka, T Englisch, P Englmaier, MA Fischer, et al. (2024). *Ökologische Zeigerwerte der Gefäßpflanzen Österreichs*. Stapfia 117: 1–146. [doi:10.2478/stapfia-2024-0001](https://doi.org/10.2478/stapfia-2024-0001). See `references.bib` for all authors.
