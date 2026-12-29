# Checklist of Austrian Bryophytes 2026

This is a copy of the data file behind the **Checklist of Austrian Bryophytes** by Zechmeister, Köckinger, Schröck, Kropik, Pöltl & Berg ([moose.univie.ac.at](https://moose.univie.ac.at)). See `references.bib` for citation.

<img src="README.png" alt="A bowl of moss, Vegsoup" width="400">

- **Source file**: <https://moose.univie.ac.at/moose.csv>, here renamed to `austrian bryophytes checklist 2026.csv`
- **Version**: file dated 2026-08-23, downloaded 2026-12-26
- **Content**: 1157 taxa. By column `phylum`: 894 mosses, 259 liverworts, and 4 hornworts (the website states 888, 265, and 4)
- **Format**: separated with comma, UTF-8, LF line endings, values containing a comma are enclosed in double quotes
- **Modifications**: the source file is separated with semicolon and was converted to comma, so that GitHub can display it as a table. The columns were renamed (see below). All values are unchanged.

## Use in the Austrian standard list 2008

The names of the bryophytes in the [Austrian standard list 2008](../austrian%20standard%20list%202008) follow this checklist, and missing taxa were added there. Former names are kept in its column `synonyms`, and the abbreviations of renamed taxa were not changed.

## Update

The checklist is updated regularly. To update, replace `austrian bryophytes checklist 2026.csv` with the current file converted in the same way and with the column names below, and adjust the dates above.

## Terms of use

See the [imprint](https://moose.univie.ac.at/imprint.html) of the source. Copyright by the University of Vienna. Non-commercial distribution of copies is allowed provided that the contents are not altered and the source is mentioned (Source: University of Vienna). Therefore, do not edit the values in `austrian bryophytes checklist 2026.csv`.

## Meaning of columns

The columns were renamed to match the other lists of this repository. The source does not document them, the descriptions below are inferred from the content.

| column | column in source | meaning |
| --- | --- | --- |
| **id** | `ID` | identifier of the source, partly empty |
| **taxon.authority** | `taxon_with_author` | accepted name including authors |
| **taxon.id** | `TAXON_ID` | identifier of the source |
| **rank** | `Rang` | one of Art (species), subsp., or var. |
| **source.abbr** | `KUERZEL` | abbreviation of the source, *not* the `abbr` of the Austrian standard list 2008 |
| **vernacular.name** | `name_ger` | German name |
| **phylum** | `klasse` | Bryophyta, Marchantiophyta, or Anthocerotophyta |
| **synonyms** | `synonym` | selected synonyms separated with comma |

The source does not supply families.
