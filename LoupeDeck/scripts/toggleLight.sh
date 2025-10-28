#!/bin/bash

# Usage: ./toggle_light.sh <entity_id>
# Example: ./toggle_light.sh light.floor_lamp

# Constants
HA_URL="http://homeassistant.local:8123"
TOKEN="YOUR_HOME_ASSISTANT_TOKEN"
ENTITY_ID=$1

# Validate input
if [ -z "$ENTITY_ID" ]; then
  echo "Usage: $0 <entity_id>"
  exit 1
fi

# Call Home Assistant API to toggle the light
curl -s -X POST "$HA_URL/api/services/light/toggle" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d "{\"entity_id\":\"$ENTITY_ID\"}"