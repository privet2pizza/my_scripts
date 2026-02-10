#!/bin/bash
if	[[ -d "$1" && -d "$2" ]]  #MUST BE 2 ARGUMENTS AND BOTH ARE DIRS
then

  INPUT_DIR="$1"
  OUTPUT_DIR="$2"

  for INPUT_FILE in "$INPUT_DIR"/*.mp3
  do

	FILENAME=$(basename "$INPUT_FILE" .mp3)
	ffmpeg -i "$INPUT_FILE" "$OUTPUT_DIR"/"$FILENAME".ogg
  
  done
  
else
	echo "Usage: $0 <input_dir> <output_dir>"
	exit 1
fi
