#!/bin/bash

# Usage: ./toggle_outlet.sh <entity_id>
# Example: ./toggle_outlet.sh switch.outlet_table_strip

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
curl -s -X POST "$HA_URL/api/services/switch/toggle" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d "{\"entity_id\":\"$ENTITY_ID\"}"
