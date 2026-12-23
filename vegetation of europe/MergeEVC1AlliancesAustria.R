#	2026-12-17
#	assign EuroVegChecklist alliances occurring in Austria
#	checklist: EuroVegChecklist version 4 (2025-06-12), file evc1 alliances v4.xlsx, https://floraveg.eu/download/
#	distribution: Preislerová et al. 2022, Appl. Veg. Sci. 25: e12642, file evc1 alliances preislerova2022.xlsx
#	data version 2 (2024-06-12, matches checklist version 3), https://zenodo.org/records/11580949

#	prepare workspace
rm(list = ls())
library(readxl)

path <- "~/Documents/vegsoup-standards/vegetation of europe"
file.checklist <- "evc1 alliances v4.xlsx"
file.distribution <- "evc1 alliances preislerova2022.xlsx"
file.german <- "evc1 alliances bergmeier2020.csv"
file.out <- "evc1 alliances austria.csv"

#	checklist with classes, orders and alliances; codes come as "AA01A (PAP-01A)"
y <- read_excel(file.path(path, file.checklist), sheet = 1, col_types = "text")
y <- as.data.frame(y, stringsAsFactors = FALSE)
y <- y[ !is.na(y$Code), ]

y$syntaxon <- trimws(sub("\\(.*$", "", y$Code))
y$evc.code <- trimws(sub("^.*\\((.+)\\)\\s*$", "\\1", y$Code))

#	use the latest versioned name and author columns
i <- tail(grep("^Syntaxon_name .*version", names(y)), 1)
j <- tail(grep("^Author .*version", names(y)), 1)
y$name <- trimws(y[[ i ]])
y$name.author <- trimws(paste(y[[ i ]], y[[ j ]]))

test <- any(duplicated(y$evc.code))
if (test) { message("duplicated EVC codes in checklist") }

#	distribution table, one row per alliance; 1 = verified, U = uncertain, empty = absent
x <- read_excel(file.path(path, file.distribution),
	sheet = "European alliances", col_types = "text")
x <- as.data.frame(x, stringsAsFactors = FALSE)

#	drop summary rows at the bottom
x <- x[ !is.na(x[[ "Code 2" ]]), ]

#	some codes come as "FA03E (QUI-03E)", some have trailing blanks
x$evc.code <- trimws(sub("^.*\\((.+)\\)\\s*$", "\\1", x[[ "Code 2" ]]))

test <- any(duplicated(x$evc.code))
if (test) { message("duplicated EVC codes in distribution table") }

#	Austrian territorial units
i <- !is.na(x[[ "Austria Alps" ]]) | !is.na(x[[ "Austria Continental" ]])
a <- data.frame(
	evc.code = x$evc.code[ i ],
	syntaxon = trimws(x[[ "Code 1" ]][ i ]),
	alliance = x[[ "Name" ]][ i ],
	alliance.author = trimws(x[[ "Name with author citation" ]][ i ]),
	aut.alps = x[[ "Austria Alps" ]][ i ],
	aut.continental = x[[ "Austria Continental" ]][ i ],
	stringsAsFactors = FALSE)

a$aut.status <- ifelse(a$aut.alps %in% "1" | a$aut.continental %in% "1",
	"verified", "uncertain")

#	link to checklist
j <- match(a$evc.code, y$evc.code)
a$in.checklist <- !is.na(j)

test <- !a$in.checklist
if (any(test)) {
	message("not in ", file.checklist, ": ",
		paste(a$evc.code[ test ], a$alliance[ test ], collapse = ", "))
}

#	name differences, checklist wins
test <- a$in.checklist & y$name.author[ j ] != a$alliance.author
if (any(test)) {
	message("name differs, taken from ", file.checklist, ":\n",
		paste(a$evc.code[ test ], ": ", a$alliance.author[ test ], " -> ",
		y$name.author[ j[ test ] ], collapse = "\n", sep = ""))
}

k <- a$in.checklist
a$syntaxon[ k ] <- y$syntaxon[ j[ k ] ]
a$alliance[ k ] <- y$name[ j[ k ] ]
a$alliance.author[ k ] <- y$name.author[ j[ k ] ]
a$verbal.diagnosis <- y$Description[ j ]

a$class.code <- sub("-.*$", "", a$evc.code)
a$order.code <- substr(a$evc.code, 1, 6)
a$class <- y$name.author[ match(a$class.code, y$evc.code) ]
a$order <- y$name.author[ match(a$order.code, y$evc.code) ]

#	german names, same EVC codes
g <- read.csv(file.path(path, file.german),
	colClasses = "character", encoding = "UTF-8")
a$german.name <- g$GermanName[ match(a$evc.code, g$EVCcode) ]

#	systematic order
a <- a[ order(a$syntaxon), c("syntaxon", "evc.code",
	"class.code", "class", "order.code", "order",
	"alliance", "alliance.author", "german.name",
	"aut.alps", "aut.continental", "aut.status",
	"in.checklist", "verbal.diagnosis") ]
rownames(a) <- NULL

#	summary
print(table(a$aut.status))
print(table(factor(a$class.code, levels = unique(a$class.code))))

#	groome NA values
a[ is.na(a) ] <- ""

write.csv(a, file.path(path, file.out), row.names = FALSE, fileEncoding = "UTF-8")
