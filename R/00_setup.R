# Audio Intelligence Lab 기본 설정

if (requireNamespace("tidyverse", quietly = TRUE)) {
  library(tidyverse)
} else {
  message("tidyverse가 설치되어 있지 않습니다. 기본 R 함수로 진행합니다.")
}

project_root <- normalizePath(".", winslash = "/", mustWork = FALSE)

paths <- list(
  metadata = file.path(project_root, "data", "metadata"),
  dictionary = file.path(project_root, "data", "dictionary"),
  flstudio_projects = file.path(project_root, "flstudio", "projects"),
  flstudio_exports = file.path(project_root, "flstudio", "exports")
)

print(paths)
