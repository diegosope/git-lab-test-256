#!/bin/sh
# Builds a one-page site from the tours.
mkdir -p site
{
  echo '<!DOCTYPE html><html lang="en"><meta charset="utf-8">'
  echo '<title>City Tours</title><h1>City Tours</h1><ul>'
  for file in tours/*.txt; do
    title=$(sed -n 's/^title: //p' "$file")
    price=$(sed -n 's/^price: //p' "$file")
    echo "<li>$title: $price</li>"
  done
  echo "</ul><p>Version: ${1:-draft}</p></html>"
} > site/index.html
