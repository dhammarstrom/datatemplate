

library(readxl)


# A for loop for importing files ###########

# All files from experiments
files <- list.files("data-raw/experiments/")

# A list to store data
combined_data <- list()

# For-loop
for(i in seq_along(files)) {

      combined_data[[i]] <- read_excel(
            paste0("data-raw/experiments/", files[i]) # Read file in iteration i
      ) |>
            dplyr::mutate(id = paste0(i, ":", id)) # Add file info to id

}


# Combine files
mytemplatedata <- dplyr::bind_rows(combined_data)


# Save data
usethis::use_data(mytemplatedata, overwrite = TRUE)

