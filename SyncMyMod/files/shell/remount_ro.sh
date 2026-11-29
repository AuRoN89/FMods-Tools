#!/bin/sh

mount -ur /fs/mp 2>/dev/null || true

for file in /fs/images/overlay*.img; do
  mount -b -r -t qnx6 -o before "$file" /fs/mp 2>/dev/null || true
done
