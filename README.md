# Resume Studio

แอปสร้างเรซูเม่ (Android) กรอกข้อมูล เลือกเทมเพลต หรือจัดหน้าเองแบบลากวาง แล้วบันทึกเป็น PDF

## สร้าง APK
push เข้า main หรือกด Actions → Build APK → Run workflow แล้วดาวน์โหลด **ResumeStudio-apk** จาก Artifacts

## อัปเดตด้วย zip
Add file → Upload files → เลือก zip ของโปรเจกต์ → Commit ระบบจะแตกไฟล์ทับและ build ให้ (ไม่แตะโฟลเดอร์ .github)

## คีย์เซ็นแอป (ถาวร)
- เก็บใน Settings → Secrets and variables → Actions: `KEYSTORE_BASE64` และ `KEY_PASSWORD`
- alias `resumestudio`
- SHA-256: `32:D4:FC:A4:4C:F9:7A:06:EA:32:F2:B9:FB:F5:14:B9:D8:05:31:68:3A:80:CB:80:CD:8A:FF:0C:BA:56:D4:FF`
- ห้ามใส่ไฟล์คีย์ลงใน repo และเก็บสำรองไว้นอก GitHub

แก้ตัวแอปที่ `www/index.html`
