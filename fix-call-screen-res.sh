#!/bin/bash
RES_DIR="android/app/src/main/res"

# Create colors.xml (if it doesn't exist)
mkdir -p "$RES_DIR/values"
if [ ! -f "$RES_DIR/values/colors.xml" ]; then
  echo '<?xml version="1.0" encoding="utf-8"?>
<resources>
    <color name="call_accept">#357a38</color>
    <color name="call_reject">#f44336</color>
</resources>' > "$RES_DIR/values/colors.xml"
fi

# Create placeholder drawables (if they don't exist)
mkdir -p "$RES_DIR/drawable"
for icon in profile_circle_bg ic_call_end_white ic_call_white; do
  if [ ! -f "$RES_DIR/drawable/${icon}.xml" ]; then
    echo '<?xml version="1.0" encoding="utf-8"?>
<shape xmlns:android="http://schemas.android.com/apk/res/android">
    <solid android:color="#CCCCCC"/>
    <corners android:radius="24dp"/>
</shape>' > "$RES_DIR/drawable/${icon}.xml"
  fi
done