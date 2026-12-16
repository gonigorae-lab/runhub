#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
JAR=/usr/lib/android-sdk/platforms/android-23/android.jar
B=build; rm -rf $B; mkdir -p $B/gen $B/obj $B/dex
aapt package -f -m -J $B/gen -M app/src/main/AndroidManifest.xml -S app/src/main/res -I $JAR
javac -nowarn --release 8 -cp $JAR -d $B/obj $(find app/src/main/java $B/gen -name '*.java') 2>&1 | grep -v "warning" || true
dalvik-exchange --dex --output=$B/dex/classes.dex $B/obj
aapt package -f -M app/src/main/AndroidManifest.xml -S app/src/main/res -A app/src/main/assets -I $JAR -F $B/unsigned.apk -0 arsc
(cd $B/dex && aapt add ../unsigned.apk classes.dex >/dev/null)
zipalign -f -p 4 $B/unsigned.apk $B/aligned.apk
[ -f release.keystore ] || keytool -genkeypair -keystore release.keystore -storepass runhub123 -keypass runhub123 -alias runhub -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=RunHub" >/dev/null 2>&1
apksigner sign --ks release.keystore --ks-pass pass:runhub123 --key-pass pass:runhub123 --ks-key-alias runhub --out $B/runhub.apk $B/aligned.apk
apksigner verify --verbose $B/runhub.apk | head -4
ls -la $B/runhub.apk
