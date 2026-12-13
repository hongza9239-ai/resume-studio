# Resume Studio

แอปสร้างเรซูเม่ (Android) กรอกข้อมูล เลือกเทมเพลต หรือจัดหน้าเองแบบลากวาง แล้วบันทึกเป็น PDF

## สร้าง APK
push เข้า main หรือกด Actions → Build APK → Run workflow แล้วดาวน์โหลด **ResumeStudio-apk** จาก Artifacts

## อัปเดตด้วย zip
Add file → Upload files → เลือก zip ของโปรเจกต์ → Commit ระบบจะแตกไฟล์ทับและ build ให้ (ไม่แตะโฟลเดอร์ .github)

## คีย์เซ็นแอป (ถาวร)
- `signing/resume.keystore` และ `signing/key.properties`
- SHA-256: `E7:B9:D3:3C:F5:B5:5E:98:BA:84:10:6E:77:90:92:56:A7:82:43:61:5A:58:77:4D:E3:B7:51:0C:43:1C:41:79`
- repo นี้ต้องเป็น **private** เพราะมีคีย์อยู่ข้างใน
- สำรองคีย์ไว้ ถ้าหายจะติดตั้งรุ่นใหม่ทับรุ่นเก่าไม่ได้

แก้ตัวแอปที่ `www/index.html`
