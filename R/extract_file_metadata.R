# 보수적인 파일 메타데이터 추출 함수
# BPM이나 오디오 디코딩은 아직 시도하지 않습니다.

extract_basic_file_metadata <- function(path) {
  if (!file.exists(path)) {
    stop("파일이 존재하지 않습니다: ", path)
  }

  info <- file.info(path)
  file_name <- basename(path)
  file_ext <- tolower(tools::file_ext(file_name))
  name_without_ext <- tools::file_path_sans_ext(file_name)

  parsed_artist <- NA_character_
  parsed_title <- NA_character_

  # ARTIST_TITLE.mp3 패턴이면 artist/title을 보수적으로 추정합니다.
  if (grepl("_", name_without_ext, fixed = TRUE)) {
    parts <- strsplit(name_without_ext, "_", fixed = TRUE)[[1]]
    if (length(parts) >= 2) {
      parsed_artist <- parts[1]
      parsed_title <- paste(parts[-1], collapse = "_")
    }
  }

  created_time <- if ("ctime" %in% names(info)) info$ctime else NA

  data.frame(
    file_name = file_name,
    file_path = normalizePath(path, winslash = "/", mustWork = FALSE),
    file_ext = file_ext,
    file_size_mb = round(as.numeric(info$size) / 1024^2, 3),
    modified_time = as.character(info$mtime),
    created_time = as.character(created_time),
    artist = parsed_artist,
    title = parsed_title,
    stringsAsFactors = FALSE
  )
}
