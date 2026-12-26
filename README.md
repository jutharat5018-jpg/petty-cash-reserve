# สมุดเงินสำรอง (Petty Cash Web App)

ลิงก์ใช้งาน: https://jutharat5018-jpg.github.io/petty-cash-reserve/

เว็บแอปหน้าเดียว (HTML) สำหรับบันทึกเงินสำรอง:

- บันทึกเงินฝากเข้า / เบิกออก
- แนบรูปบิล/สลิปหลายรูปต่อรายการ
- สรุปยอดคงเหลือ, รายการวันนี้, สรุปรายเดือน, สรุปตามหมวดหมู่
- หน้าตาทันสมัย รองรับมือถือ มีโหมดมืด/สว่าง ค้นหาและกรองรายการ
- อัปโหลดรูปสลิปขึ้น Google Drive อัตโนมัติ จัดโฟลเดอร์ `สลิป/เดือน/ประเภท-หมวดหมู่/`
- ดาวน์โหลด / กู้คืน ZIP (มีโฟลเดอร์ `สลิป/` + CSV + backup.json)

## บันทึกรูปสลิปลง Google Drive อัตโนมัติ (ตั้งค่าให้แล้ว)

1. เปิดลิงก์ https://jutharat5018-jpg.github.io/petty-cash-reserve/ ใน Chrome/Edge
2. กด **"เชื่อมต่อ Google Drive (อัตโนมัติ)"** ครั้งเดียว → อนุญาตสิทธิ์ด้วยบัญชี Google ที่เพิ่มเป็น Test user (`jutharat.aut@pvc.ac.th`)
   - ถ้าขึ้นเตือน "แอปยังไม่ได้รับการยืนยัน" ให้กด **Advanced → Go to Petty Cash Reserve (unsafe)**
3. หลังจากนั้นทุกครั้งที่กดบันทึกรายการ รูปสลิปจะอัปโหลดขึ้น Google Drive อัตโนมัติในโฟลเดอร์ `สลิป/เดือน/ประเภท-หมวดหมู่/`

> **หมายเหตุ:** OAuth Client ID ฝังไว้ในเว็บแล้ว (ไม่ใช่ความลับ ใช้ได้เฉพาะ Origin `https://jutharat5018-jpg.github.io` และ `http://localhost:3000`) และแอปอยู่ในโหมด **Testing** จึงอนุญาตเฉพาะ Test user ที่เพิ่มไว้ (สูงสุด 100 บัญชี)
> ข้อมูลรายการยังเก็บแยกในเบราว์เซอร์ของแต่ละคน (IndexedDB) การแชร์ลิงก์จะแชร์ "ตัวเว็บ" ไม่ได้แชร์ข้อมูลบัญชีเดียวกัน

## อัปโหลดขึ้น GitHub + เปิดลิงก์สาธารณะ (ทำไว้แล้ว)

1. สร้าง Repository ใหม่บน GitHub (เว้นว่างไว้ ไม่ต้องสร้าง README)
2. รันคำสั่งในโฟลเดอร์นี้:

```powershell
git remote add origin https://github.com/<USER>/<REPO>.git
git branch -M main
git push -u origin main
```

3. ในหน้า GitHub → **Settings → Pages** → ตั้ง Build and deployment เป็น **Deploy from a branch** → เลือก `main` / `/ (root)`
4. รอ ~1 นาที แล้วจะได้ลิงก์ `https://<USER>.github.io/<REPO>/`
