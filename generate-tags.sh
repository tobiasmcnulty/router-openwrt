#!/bin/bash

# Generate git tags for a given version number
# Usage: ./generate-tags.sh <version>
# Example: ./generate-tags.sh 25.12.5

if [ -z "$1" ]; then
  echo "Error: Version number required"
  echo "Usage: $0 <version>"
  echo "Example: $0 25.12.5"
  exit 1
fi

VERSION="$1"

# Define the three tags
TAGS=(
  "${VERSION}_rockchip_armv8_friendlyarm_nanopi-r2s"
  "${VERSION}_rockchip_armv8_friendlyarm_nanopi-r4s"
  "${VERSION}_x86_64"
)

# Create the git tags
for tag in "${TAGS[@]}"; do
  git tag "$tag"
  echo "Created tag: $tag"
done

echo ""
echo "Tags created successfully. Push with: git push origin --tags"
