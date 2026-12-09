# Run from the root of your Quarto project, before quarto render.
# Install vitae, rmarkdown, tibble and tinytex separately if needed.
rmarkdown::render("resume/Resume.Rmd", output_file = "Resume.pdf", quiet = FALSE)
stopifnot(file.exists("resume/Resume.pdf"))
