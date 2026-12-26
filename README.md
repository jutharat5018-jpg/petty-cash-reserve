# สมุดเงินสำรอง (Petty Cash Web App)

เว็บแอปหน้าเดียว (HTML) สำหรับบันทึกเงินสำรอง:

- บันทึกเงินฝากเข้า / เบิกออก
- แนบรูปบิล/สลิปหลายรูปต่อรายการ
- สรุปยอดคงเหลือ, รายการวันนี้, สรุปรายเดือน, สรุปตามหมวดหมู่
- จัดโฟลเดอร์สลิปตาม `เดือน/ประเภท-หมวดหมู่/`
- ดาวน์โหลด ZIP (มีโฟลเดอร์ `สลิป/` + CSV + backup.json)
- ตัวเลือกเชื่อมโฟลเดอร์ปลายทาง (File System Access API) เพื่อบันทึกรูปลงโฟลเดอร์ Google Drive (Google Drive for Desktop) อัตโนมัติ

## ใช้งาน

เปิดไฟล์ `index.html` ใน Chrome/Edge หรือเข้าใช้งานผ่านลิงก์ GitHub Pages หลังเปิดใช้งาน Pages

> **สำคัญ:** ข้อมูลและสลิปของแต่ละคนเก็บแยกกันในเบราว์เซอร์/เครื่องของผู้นั้น (IndexedDB) การแชร์ลิงก์จะแชร์ "ตัวเว็บ" ไม่ได้แชร์ข้อมูลบัญชีเดียวกัน
> ถ้าต้องการให้หลายคนเห็นข้อมูลชุดเดียวกัน ต้องใช้แบ็กเอนด์/ฐานข้อมูลร่วม (เช่น Google Sheets/Drive API หรือ Firebase)

## อัปโหลดขึ้น GitHub + เปิดลิงก์สาธารณะ

1. สร้าง Repository ใหม่บน GitHub (เว้นว่างไว้ ไม่ต้องสร้าง README)
2. รันคำสั่งในโฟลเดอร์นี้:

```powershell
git remote add origin https://github.com/<USER>/<REPO>.git
git branch -M main
git push -u origin main
```

3. ในหน้า GitHub → **Settings → Pages** → ตั้ง Build and deployment เป็น **GitHub Actions** (workflow `pages.yml` จะทำงานอัตโนมัติ)
4. รอ ~1 นาที แล้วจะได้ลิงก์ `https://<USER>.github.io/<REPO>/`
