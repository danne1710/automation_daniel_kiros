#!/bin/bash
# Ändrar ett värde i en befintlig konfigurationsfil.
# Användning: ./scripts/andra_config.sh <fil> <nyckel> <nytt värde>

fil="$1"
nyckel="$2"
varde="$3"

if [ $# -ne 3 ]; then
    echo "Användning: $0 <fil> <nyckel> <nytt värde>"
    exit 1
fi

# Avbryt om filen eller inställningen inte finns
if ! grep -q "^$nyckel=" "$fil"; then
    echo "Hittar inte inställningen $nyckel i $fil"
    exit 1
fi

echo "Före:  $(grep "^$nyckel=" "$fil")"

# Byt ut hela raden som börjar med nyckeln.
# -i.bak ändrar direkt i filen och sparar originalet som <fil>.bak
sed -i.bak "s|^$nyckel=.*|$nyckel=$varde|" "$fil"

echo "Efter: $(grep "^$nyckel=" "$fil")"
