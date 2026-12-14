#!/usr/bin/env bash
# ปรับโปรเจกต์ Android ที่ Capacitor สร้างขึ้น
set -euo pipefail
cp -r android-res/. android/app/src/main/res/
find android/app/src/main/res -name splash.png -path '*drawable*' -exec cp splash.png {} \;
# เลขเวอร์ชันเพิ่มทุกครั้งที่ build จึงติดตั้งทับของเก่าได้
sed -i "s/versionCode 1$/versionCode ${GITHUB_RUN_NUMBER:-1}/" android/app/build.gradle
sed -i "s/versionName \"1.0\"/versionName \"${VERSION_NAME:-1.0.0}\"/" android/app/build.gradle
# คีย์เก็บใน GitHub Secrets เท่านั้น ห้ามใส่ไฟล์คีย์ลงใน repo
if [ -z "${KEYSTORE_BASE64:-}" ] || [ -z "${KEY_PASSWORD:-}" ]; then
  echo "::error::ยังไม่ได้ตั้ง Secrets ชื่อ KEYSTORE_BASE64 และ KEY_PASSWORD (Settings > Secrets and variables > Actions)"; exit 1
fi
export KEYSTORE_FILE="${RUNNER_TEMP:-/tmp}/resume.keystore"
printf '%s' "$KEYSTORE_BASE64" | tr -d ' \r\n' | base64 -d > "$KEYSTORE_FILE"
FP=$(keytool -list -v -keystore "$KEYSTORE_FILE" -storepass "$KEY_PASSWORD" 2>/dev/null | grep 'SHA256:' | head -1 | sed 's/^ *//') || true
[ -n "$FP" ] || { echo "::error::เปิดคีย์ไม่ได้ ตรวจค่า KEYSTORE_BASE64 และ KEY_PASSWORD"; exit 1; }
if ! grep -q "resumeSigning" android/app/build.gradle; then
cat >> android/app/build.gradle <<'GRADLE'

// resumeSigning
android {
    signingConfigs {
        resume {
            storeFile file(System.getenv("KEYSTORE_FILE"))
            storePassword System.getenv("KEY_PASSWORD")
            keyAlias "resumestudio"
            keyPassword System.getenv("KEY_PASSWORD")
        }
    }
    buildTypes {
        debug { signingConfig signingConfigs.resume }
        release { signingConfig signingConfigs.resume }
    }
}
GRADLE
fi
# ขั้น Build ต้องรู้ที่อยู่ของคีย์ด้วย
[ -n "${GITHUB_ENV:-}" ] && echo "KEYSTORE_FILE=$KEYSTORE_FILE" >> "$GITHUB_ENV" || true
echo "Signing key $FP"
[ -n "${GITHUB_STEP_SUMMARY:-}" ] && echo "### Signing key
\`$FP\`" >> "$GITHUB_STEP_SUMMARY" || true
