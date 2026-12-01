
#!/bin/bash

echo "Starting portfolio validation..."

# Check required files
files=(
    "index.html"
    "css/style.css"
    "js/main.js"
)

for file in "${files[@]}"; do
    if [ -f "$file" ]; then
        echo "PASS: $file exists"
    else
        echo "FAIL: $file is missing"
        exit 1
    fi
done

echo "All project checks passed!"
