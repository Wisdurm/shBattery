## Get battery percentage
bat_amount=$(bat_device=$(upower -e | head -n 1) && upower -i $bat_device | grep "percentage" | tr -d -c 0-9)
TEXT="${bat_amount} % battery"

FILLER=""
for l in $(seq 1 $(( (100/2) - (${#TEXT}/2) )));
do
	FILLER="${FILLER} "
done

echo "${FILLER}${TEXT}"

## Make bar

EDGE=""
for k in $(seq 1 102);
do
	EDGE="${EDGE}="
done

RED='\033[0;31m'
GREEN='\033[0;32m'
GRAY='\033[0;37m'

echo -e "${GRAY}${EDGE}"

# full amount
bar="${GRAY}|${GREEN}" # Bar start
for i in $(seq 1 $bat_amount);
do
	bar="${bar}="
done

# rest
bar="${bar}${RED}" # Red text
for j in $(seq 1 $((100-$bat_amount)));
do
	bar="${bar}="
done

bar="${bar}${GRAY}|" # Bar end

## Print bar
echo -e $bar

echo -e "${GRAY}${EDGE}"
