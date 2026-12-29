#!/bin/bash
# Analyserar en databaslogg och sparar alla felmeddelanden i en rapport.
# Användning: ./scripts/analysera_logg.sh <loggfil>

loggfil="$1"
rapport="reports/felrapport.txt"

# Avbryt om loggfilen inte finns
if [ ! -f "$loggfil" ]; then
    echo "Hittar inte loggfilen: $loggfil"
    exit 1
fi

mkdir -p reports

# Mönstret: rad som börjar med datum, tid och sedan ERROR.
# Då räknas inte INFO-rader som bara nämner ordet ERROR.
monster="^[^ ]+ [^ ]+ ERROR "

# -c räknar rader, -E ger utökade reguljära uttryck
antal=$(grep -cE "$monster" "$loggfil")

# Allt mellan { } skrivs till rapportfilen
{
    echo "Felrapport"
    echo "Skapad: $(date '+%Y-%m-%d %H:%M')"
    echo "Loggfil: $loggfil"
    echo "Antal fel: $antal"
    echo
    grep -E "$monster" "$loggfil"
} > "$rapport"

echo "Klart. $antal fel hittades. Rapport: $rapport"
