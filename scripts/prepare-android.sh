#!/usr/bin/env bash
# ปรับโปรเจกต์ Android ที่ Capacitor สร้างขึ้น
set -euo pipefail
cp -r android-res/. android/app/src/main/res/
find android/app/src/main/res -name splash.png -path '*drawable*' -exec cp splash.png {} \;
# เลขเวอร์ชันเพิ่มทุกครั้งที่ build จึงติดตั้งทับของเก่าได้
sed -i "s/versionCode 1$/versionCode ${GITHUB_RUN_NUMBER:-1}/" android/app/build.gradle
sed -i "s/versionName \"1.0\"/versionName \"${VERSION_NAME:-1.0.0}\"/" android/app/build.gradle
# เซ็นทุกรุ่นด้วยคีย์ถาวรใน signing/ เท่านั้น
[ -f signing/resume.keystore ] && [ -f signing/key.properties ] || { echo "::error::ไม่พบคีย์ใน signing/"; exit 1; }
if ! grep -q "resumeSigning" android/app/build.gradle; then
cat >> android/app/build.gradle <<'GRADLE'

// resumeSigning
def keyProps = new Properties()
file("${rootProject.projectDir}/../signing/key.properties").withInputStream { keyProps.load(it) }
android {
    signingConfigs {
        resume {
            storeFile file("${rootProject.projectDir}/../signing/resume.keystore")
            storePassword keyProps['KEY_PASSWORD']
            keyAlias keyProps['KEY_ALIAS']
            keyPassword keyProps['KEY_PASSWORD']
        }
    }
    buildTypes {
        debug { signingConfig signingConfigs.resume }
        release { signingConfig signingConfigs.resume }
    }
}
GRADLE
fi
. signing/key.properties
FP=$(keytool -list -v -keystore signing/resume.keystore -storepass "$KEY_PASSWORD" 2>/dev/null | grep 'SHA256:' | head -1 | sed 's/^ *//')
echo "Signing key $FP"
[ -n "${GITHUB_STEP_SUMMARY:-}" ] && echo "### Signing key
\`$FP\`" >> "$GITHUB_STEP_SUMMARY" || true
