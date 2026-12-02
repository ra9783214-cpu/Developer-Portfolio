
#!/bin/bash

echo "===== FILE ORGANIZER ====="

mkdir -p Documents Images Others

for file in *; do
    if [ -f "$file" ]; then
        case "$file" in
            *.txt|*.pdf|*.docx)
                mv "$file" Documents/
                ;;
            *.jpg|*.jpeg|*.png)
                mv "$file" Images/
                ;;
            *.sh)
                ;;
            *)
                mv "$file" Others/
                ;;
        esac
    fi
done

echo "Files organized successfully!"
