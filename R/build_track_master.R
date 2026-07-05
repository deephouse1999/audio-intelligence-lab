# MP3 파일을 스캔해 track_master.csv 초안을 만듭니다.
# 기존 수동 편집 파일이 있으면 먼저 백업합니다.

source("R/extract_file_metadata.R")

build_track_master <- function(source_dir, output_path = "data/metadata/track_master.csv") {
  if (!dir.exists(source_dir)) {
    stop("source_dir가 존재하지 않습니다: ", source_dir)
  }

  mp3_files <- list.files(
    source_dir,
    pattern = "\\.mp3$",
    recursive = TRUE,
    full.names = TRUE,
    ignore.case = TRUE
  )

  metadata <- if (length(mp3_files) == 0) {
    data.frame(
      file_name = character(),
      file_path = character(),
      file_ext = character(),
      file_size_mb = numeric(),
      modified_time = character(),
      created_time = character(),
      artist = character(),
      title = character(),
      stringsAsFactors = FALSE
    )
  } else {
    do.call(rbind, lapply(mp3_files, extract_basic_file_metadata))
  }

  track_master <- data.frame(
    track_id = seq_len(nrow(metadata)),
    file_name = metadata$file_name,
    file_path = metadata$file_path,
    artist = metadata$artist,
    title = metadata$title,
    year = NA,
    genre = NA,
    bpm = NA,
    key = NA,
    duration_sec = NA,
    source_note = "generated_from_file_scan",
    stringsAsFactors = FALSE
  )

  if (file.exists(output_path)) {
    backup_path <- paste0(output_path, ".backup_", format(Sys.time(), "%Y%m%d_%H%M%S"))
    file.copy(output_path, backup_path, overwrite = FALSE)
    message("기존 track_master.csv를 백업했습니다: ", backup_path)
  }

  dir.create(dirname(output_path), recursive = TRUE, showWarnings = FALSE)
  write.csv(track_master, output_path, row.names = FALSE, na = "")
  message("track_master.csv를 저장했습니다: ", output_path)

  invisible(track_master)
}

# 사용 예:
# build_track_master("data/raw")
