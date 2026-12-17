#	2026-12-17
#	assign EuroVegChecklist alliances occurring in Austria
#	distribution: Preislerová et al. 2022, Appl. Veg. Sci. 25: e12642, file evc1 alliances preislerova2022.xlsx
#	data version 2 (2024-06-12, EuroVegChecklist v3), https://zenodo.org/records/11580949

#	prepare workspace
rm(list = ls())
library(readxl)

path <- "~/Documents/vegsoup-standards/vegetation of europe"
file.distribution <- "evc1 alliances preislerova2022.xlsx"
file.alliances <- "evc1 alliances.csv"
file.german <- "evc1 alliances bergmeier2020.csv"
file.out <- "evc1 alliances austria.csv"

#	distribution table, one row per alliance; 1 = verified, U = uncertain, empty = absent
x <- read_excel(file.path(path, file.distribution),
	sheet = "European alliances", col_types = "text")
x <- as.data.frame(x, stringsAsFactors = FALSE)

#	drop summary rows at the bottom
x <- x[ !is.na(x[[ "Code 2" ]]), ]

#	some codes come as "FA03E (QUI-03E)", some have trailing blanks
x$evc.code <- trimws(sub("^.*\\((.+)\\)\\s*$", "\\1", x[[ "Code 2" ]]))
x$syntaxon <- trimws(x[[ "Code 1" ]])

test <- any(duplicated(x$evc.code))
if (test) { message("duplicated EVC codes in distribution table") }

#	Austrian territorial units
x$aut.alps <- x[[ "Austria Alps" ]]
x$aut.continental <- x[[ "Austria Continental" ]]

i <- !is.na(x$aut.alps) | !is.na(x$aut.continental)
a <- data.frame(
	syntaxon = x$syntaxon[ i ],
	evc.code = x$evc.code[ i ],
	alliance = x[[ "Name" ]][ i ],
	alliance.author = x[[ "Name with author citation" ]][ i ],
	aut.alps = x$aut.alps[ i ],
	aut.continental = x$aut.continental[ i ],
	stringsAsFactors = FALSE)

a$aut.status <- ifelse(a$aut.alps %in% "1" | a$aut.continental %in% "1",
	"verified", "uncertain")

#	checklist with classes, orders and alliances
y <- read.csv(file.path(path, file.alliances),
	colClasses = "character", encoding = "UTF-8")
#	same codes, adds german names
g <- read.csv(file.path(path, file.german),
	colClasses = "character", encoding = "UTF-8")

a$class.code <- sub("-.*$", "", a$evc.code)
a$order.code <- substr(a$evc.code, 1, 6)
a$class <- y$Name[ match(a$class.code, y$EVCcode) ]
a$order <- y$Name[ match(a$order.code, y$EVCcode) ]
a$german.name <- g$GermanName[ match(a$evc.code, g$EVCcode) ]
a$verbal.diagnosis <- y$VerbalDiagnosis[ match(a$evc.code, y$EVCcode) ]
a$in.evc1.csv <- a$evc.code %in% y$EVCcode

#	alliances missing in the older checklist csv
test <- !a$in.evc1.csv
if (any(test)) {
	message("not in ", file.alliances, ": ",
		paste(a$evc.code[ test ], a$alliance[ test ], collapse = ", "))
}

#	name differences between both sources
j <- match(a$evc.code, y$EVCcode)
test <- !is.na(j) & trimws(y$Name[ j ]) != trimws(a$alliance.author)
if (any(test)) {
	message("name differs from ", file.alliances, ": ",
		paste(a$evc.code[ test ], collapse = ", "))
}

#	systematic order
a <- a[ order(a$syntaxon), c("syntaxon", "evc.code",
	"class.code", "class", "order.code", "order",
	"alliance", "alliance.author", "german.name",
	"aut.alps", "aut.continental", "aut.status",
	"in.evc1.csv", "verbal.diagnosis") ]
rownames(a) <- NULL

#	summary
print(table(a$aut.status))
print(table(factor(a$class.code, levels = unique(a$class.code))))

#	groome NA values
a[ is.na(a) ] <- ""

write.csv(a, file.path(path, file.out), row.names = FALSE, fileEncoding = "UTF-8")
