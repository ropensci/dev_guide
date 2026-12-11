# Update the creators in .zenodo.json based on rOpenSci's team data.
# Run from the repository root: Rscript scripts/zenodo-metadata.R
#
# - Nobody is ever removed from the creators, people are only added.
# - New creators are current and past editors, and current and past staff
#   who participate in software review, as listed in roweb3's team.json.
#   They are added at the end, sorted by family name.
# - Every creator (except rOpenSci) needs an ORCID, taken from team.json.
# - Affiliations are not included.
# - Names are formatted as "Family, Given". The family name is assumed to be
#   the last word of the name, unless stated otherwise in `family_names` below.

# Family names that are not simply the last word of the name
family_names <- c(
  "Yanina Bellini Saibene" = "Bellini Saibene",
  "Lucy D'Agostino McGowan" = "D'Agostino McGowan",
  "Natalia da Silva" = "da Silva",
  "Ronny A. Hernández Mora" = "Hernández Mora"
)

# Helpers ----------------------------------------------------------------

get_family <- function(name) {
  if (name %in% names(family_names)) {
    family_names[[name]]
  } else {
    sub("^.* ", "", name)
  }
}

# "Given Family" -> "Family, Given"
format_name <- function(name) {
  family <- get_family(name)
  given <- substr(name, 1, nchar(name) - nchar(family) - 1)
  sprintf("%s, %s", family, given)
}

# "Family, Given" -> "Given Family"
unformat_name <- function(name) {
  if (!grepl(",", name)) {
    return(name)
  }
  parts <- trimws(strsplit(name, ",")[[1]])
  paste(parts[2], parts[1])
}

is_new_creator_candidate <- function(member) {
  roles <- c(unlist(member[["roles"]]), unlist(member[["past_roles"]]))
  participates <- unlist(member[["participates"]])
  "editor" %in% roles ||
    ("staff" %in% roles && "software-review" %in% participates)
}

member_to_creator <- function(member) {
  list(name = format_name(member[["name"]]), orcid = member[["orcid"]])
}

find_team_member <- function(creator, team) {
  for (member in team) {
    same_orcid <- !is.null(creator[["orcid"]]) &&
      identical(member[["orcid"]], creator[["orcid"]])
    same_name <- member[["name"]] == unformat_name(creator[["name"]])
    if (same_orcid || same_name) {
      return(member)
    }
  }
  NULL
}

update_creator <- function(creator, team) {
  if (creator[["name"]] == "rOpenSci") {
    return(creator)
  }
  member <- find_team_member(creator, team)
  if (is.null(member)) {
    return(list(name = creator[["name"]], orcid = creator[["orcid"]]))
  }
  list(
    name = format_name(member[["name"]]),
    orcid = member[["orcid"]] %||% creator[["orcid"]]
  )
}

lacks_orcid <- function(creator) {
  creator[["name"]] != "rOpenSci" && !nzchar(creator[["orcid"]] %||% "")
}

# Data -------------------------------------------------------------------

team <- jsonlite::read_json(
  "https://raw.githubusercontent.com/ropensci/roweb3/refs/heads/main/data/team/team.json"
)

zenodo_path <- ".zenodo.json"
zenodo <- jsonlite::read_json(zenodo_path)

# Existing creators, kept in their current order
existing <- lapply(zenodo[["creators"]], update_creator, team = team)

# New creators, sorted by family name
existing_names <- vapply(existing, \(x) x[["name"]], character(1))
candidates <- Filter(is_new_creator_candidate, team)
new <- Filter(
  \(member) !format_name(member[["name"]]) %in% existing_names,
  candidates
)
new_families <- vapply(new, \(member) get_family(member[["name"]]), character(1))
added <- lapply(new[order(tolower(new_families))], member_to_creator)

creators <- c(existing, added)

# Checks and output ------------------------------------------------------

missing <- Filter(lacks_orcid, creators)
if (length(missing) > 0) {
  stop(
    "Missing ORCID in roweb3's team.json for: ",
    toString(vapply(missing, \(x) unformat_name(x[["name"]]), character(1))),
    "\n.zenodo.json not updated.",
    call. = FALSE
  )
}

zenodo[["creators"]] <- creators

jsonlite::write_json(
  zenodo,
  zenodo_path,
  pretty = 4,
  auto_unbox = TRUE
)

if (length(added) > 0) {
  message(
    "Added: ",
    toString(vapply(added, \(x) unformat_name(x[["name"]]), character(1)))
  )
}
