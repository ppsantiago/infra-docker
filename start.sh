#!/bin/bash

# Find all directories containing docker-compose files and start them
for dir in */; do
    if [ -f "${dir}docker-compose.yml" ] || [ -f "${dir}docker-compose.yaml" ]; then
        echo "Starting docker-compose in ${dir}"
        cd "$dir"
        docker-compose up -d
        cd ..
    fi
done

echo "All docker-compose services have been started"
