#!/bin/bash

# Function to check a single URL status
check_url() {
    local url="$1"
    
    
    curl -Is "$url" > /dev/null
    
    
    if [ $? -eq 0 ]; then
        
        echo -e "✅ $url is \033[32mUP\033[0m"
    else
        
        echo -e "❌ $url is \033[31mDOWN\033[0m"
    fi
}

# --- Main Script Execution ---


if [ $# -eq 0 ]; then
   
    echo "Usage: $0 <URL1> [URL2] [URL3]..."
    exit 1
fi

echo "--- Website Status Report ---"


for site in "$@"; do
    check_url "$site"
done

echo "---------------------------"