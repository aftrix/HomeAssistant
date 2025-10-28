#!/bin/bash

# Usage: ./adjust_brightness.sh <step> <entity_id>
# Example: ./adjust_brightness.sh 10 light.floor_lamp

# Constants
HA_URL="http://homeassistant.local:8123"
TOKEN="YOUR_HOME_ASSISTANT_TOKEN"
STEP=$1         # Brightness increment (+10 or -10)
ENTITY_ID=$2    # Home Assistant light entity_id

# Validate input
if [ -z "$STEP" ] || [ -z "$ENTITY_ID" ]; then
  echo "Usage: $0 <brightness_step> <entity_id>"
  exit 1
fi

# Prepare file path for individual entity brightness storage
SAFE_ENTITY_NAME=$(echo "$ENTITY_ID" | tr '.' '_')
BRIGHTNESS_DIR="$HOME/.loupedeck"
BRIGHTNESS_FILE="$BRIGHTNESS_DIR/brightness_$SAFE_ENTITY_NAME"

# Create directory if not exists
mkdir -p "$BRIGHTNESS_DIR"

# Ensure file exists with default brightness
if [ ! -f "$BRIGHTNESS_FILE" ]; then
  echo 128 > "$BRIGHTNESS_FILE"  # default starting brightness
fi

# Read current value
CURRENT=$(cat "$BRIGHTNESS_FILE")
NEW=$((CURRENT + STEP))

# Clamp to valid range
if [ "$NEW" -gt 255 ]; then NEW=255; fi
if [ "$NEW" -lt 1 ]; then NEW=1; fi

# Save updated brightness
echo "$NEW" > "$BRIGHTNESS_FILE"

# Call Home Assistant
curl -s -X POST "$HA_URL/api/services/light/turn_on" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d "{\"entity_id\":\"$ENTITY_ID\", \"brightness\":$NEW}"