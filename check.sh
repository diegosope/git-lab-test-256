#!/bin/sh
# Checks that every tour has a title, a price and its hours.
status=0
for file in tours/*.txt; do
  for field in title price hours; do
    if ! grep -q "^$field: ." "$file"; then
      echo "$file: missing $field"
      status=1
    fi
  done
done
[ $status -eq 0 ] && echo "All tours are complete."
exit $status
