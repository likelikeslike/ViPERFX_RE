#!/system/bin/sh
MODDIR=${0%/*}

for cfg in "$MODDIR"/odm/etc/audio_effects*.xml; do
  [ -f "$cfg" ] || continue
  target="/odm/etc/${cfg##*/}"
  [ -f "$target" ] || continue
  grep -q 'v4a_re' "$target" 2>/dev/null && continue
  if ! chcon u:object_r:vendor_configs_file:s0 "$cfg"; then
    echo "ViPER4Android-RE: Failed to label ODM config: $cfg" >&2
  fi
  if ! mount -o bind "$cfg" "$target"; then
    echo "ViPER4Android-RE: Failed to bind ODM config: $cfg -> $target" >&2
  fi
done
