# About this data set

This is an unaltered copy of the data file behind the **Checklist of Austrian Bryophytes** by Zechmeister, Köckinger, Schröck, Kropik, Pöltl & Berg ([moose.univie.ac.at](https://moose.univie.ac.at)). See `references.bib` for citation.

- **Source file**: <https://moose.univie.ac.at/moose.csv>, here renamed to `austrian bryophytes checklist 2026.csv`
- **Version**: file dated 2026-08-23, downloaded 2026-12-26
- **Content**: 1157 taxa. By column `klasse`: 894 mosses, 259 liverworts, and 4 hornworts (the website states 888, 265, and 4)
- **Format**: separated with semicolon, UTF-8 with byte order mark, CRLF line endings. Read it without quote handling, some values contain stray double quotes.

The checklist is updated regularly. To update, replace `austrian bryophytes checklist 2026.csv` with the current file and adjust the dates above.

**Terms of use** ([imprint](https://moose.univie.ac.at/imprint.html)): copyright by the University of Vienna. Non-commercial distribution of copies is allowed provided that the contents are not altered and the source is mentioned (Source: University of Vienna). Therefore, do not edit `austrian bryophytes checklist 2026.csv`.

## Meaning of columns

The source does not document the columns, the descriptions below are inferred from the content.

- **ID**, **TAXON_ID**: identifiers of the source (`ID` is partly empty)
- **taxon_with_author**: accepted name including authors
- **Rang**: rank, one of Art (species), subsp., or var.
- **KUERZEL**: abbreviation of the source, *not* the `abbr` of the Austrian standard list 2008
- **name_ger**: German name
- **klasse**: Bryophyta, Marchantiophyta, or Anthocerotophyta
- **synonym**: selected synonyms separated with comma

The source does not supply families.
