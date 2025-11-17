#!/bin/bash

# Function: sort files by extension
sort_files() {
    DIR="${1:-.}"
    cd "$DIR" || { echo "❌ Directory not found!"; return; }

    for file in *; do
        [ -d "$file" ] && continue  # Skip directories

        ext="${file##*.}"
        ext_lower=$(echo "$ext" | tr '[:upper:]' '[:lower:]')

        case "$ext_lower" in
            jpg|jpeg|png|gif|bmp|webp) folder="Images" ;;
            doc|docx|pdf|odt) folder="Documents" ;;
            txt|md|rtf) folder="TextFiles" ;;
            xls|xlsx|csv|ods) folder="Spreadsheets" ;;
            ppt|pptx|odp) folder="Presentations" ;;
            mp3|wav|flac|m4a) folder="Audio" ;;
            mp4|mkv|avi|mov|wmv) folder="Videos" ;;
            zip|rar|7z|tar|gz) folder="Archives" ;;
            *) folder="Others" ;;
        esac

        mkdir -p "$folder"
        mv "$file" "$folder/" 2>/dev/null
    done

    echo "✅ Files in '$DIR' have been sorted successfully!"
}

# Function: display contents of a directory
view_directory() {
    read -p "📁 Enter directory to view: " DIR
    if [ -d "$DIR" ]; then
        echo "📂 Contents of $DIR:"
        ls -R "$DIR"
    else
        echo "❌ Directory not found!"
    fi
}

# Main Menu
while true; do
    echo ""
    echo "============================="
    echo "   FILE SORTING MENU SYSTEM  "
    echo "============================="
    echo "1. Sort files in a directory"
    echo "2. View sorted directory"
    echo "3. Exit"
    echo "-----------------------------"
    read -p "Enter your choice [1-3]: " choice

    case $choice in
        1)
            read -p "Enter directory path to sort (default: current): " dir
            dir=${dir:-.}
            sort_files "$dir"
            ;;
        2)
            view_directory
            ;;
        3)
            echo "👋 Exiting... Goodbye!"
            break
            ;;
        *)
            echo "❌ Invalid choice! Please enter 1, 2, or 3."
            ;;
    esac
done
