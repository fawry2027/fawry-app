#!/usr/bin/env bash
# يُشغَّل بعد: npx cap add android
set -e
RES=android/app/src/main/res
MAN=android/app/src/main/AndroidManifest.xml
ICON=www/image_9208f7b4.jpg

# صلاحيات الإشعارات والمنبهات الدقيقة (للتذكيرات) والميكروفون (للمساعد الصوتي)
for perm in POST_NOTIFICATIONS USE_EXACT_ALARM SCHEDULE_EXACT_ALARM RECEIVE_BOOT_COMPLETED WAKE_LOCK VIBRATE RECORD_AUDIO MODIFY_AUDIO_SETTINGS; do
  grep -q "android.permission.$perm" $MAN || sed -i "s#</manifest>#    <uses-permission android:name=\"android.permission.$perm\" />\n</manifest>#" $MAN
done

# أيقونة التطبيق من صورة الشعار
rm -rf $RES/mipmap-anydpi-v26
for pair in mdpi:48 hdpi:72 xhdpi:96 xxhdpi:144 xxxhdpi:192; do
  d=${pair%%:*}; sz=${pair##*:}
  mkdir -p $RES/mipmap-$d
  convert $ICON -resize ${sz}x${sz}! $RES/mipmap-$d/ic_launcher.png
  cp $RES/mipmap-$d/ic_launcher.png $RES/mipmap-$d/ic_launcher_round.png
  cp $RES/mipmap-$d/ic_launcher.png $RES/mipmap-$d/ic_launcher_foreground.png
done
mkdir -p $RES/drawable
convert $ICON -resize 96x96! $RES/drawable/ic_stat_icon_config_sample.png
