# World Class Plastic - เว็บไซต์บริษัท

เว็บไซต์ของบริษัท เวิลด์คลาสพลาสติก จำกัด โรงงานผลิตและขายส่งถุงขยะ รับผลิต OEM

**เว็บจริง:** https://wcp-web.worldclassplastic.workers.dev (กำลังย้ายไป `worldclassplastic.co.th`)

> กฎการทำงานทั้งหมดอยู่ใน [AGENTS.md](AGENTS.md) และ [CLAUDE.md](CLAUDE.md) อ่านก่อนแก้เว็บ

## เทคโนโลยี

- [Astro](https://astro.build) สร้างเป็น HTML แบบ static ไม่มีฐานข้อมูล ไม่มี React
- ขึ้นเว็บบน Cloudflare Workers (Worker `wcp-web` บัญชี World Class Plastic) ตั้งค่าใน `wrangler.jsonc`
- ลูกค้าติดต่อผ่าน LINE OA อย่างเดียว ไม่มีแบบฟอร์ม
- วัดผลด้วย Google Tag Manager (รหัสอยู่ที่ `site.gtmId` ใน `src/data/site.ts`)

## โครงสร้าง

```
wcp-web/
├── src/
│   ├── data/
│   │   ├── site.ts          # ข้อมูลธุรกิจ: ติดต่อ ตัวเลข ใบรับรอง (แก้ข้อมูลที่นี่ที่เดียว)
│   │   ├── products.ts      # สินค้าและตารางสเปก
│   │   └── knowledge.ts     # หมวดบทความ
│   ├── content/knowledge/   # บทความ หนึ่งไฟล์ .md ต่อหนึ่งบทความ
│   ├── pages/               # หน้าเว็บ (หน้าแรก สินค้า OEM ส่งออก บทความ เกี่ยวกับเรา ติดต่อ)
│   ├── components/          # ชิ้นส่วนหน้าเว็บ
│   ├── layouts/Base.astro   # โครงหน้าเว็บทุกหน้า
│   └── styles/global.css    # สีและฟอนต์ของเว็บ
├── public/images/           # รูป แยกตามหมวด
├── tools/
│   ├── check-data.mjs       # ตรวจข้อมูลที่ยังรอยืนยัน
│   └── crop-images.ps1      # ครอปรูปจาก inbox มาไว้ที่ public/images
├── archive/html-mockup/     # เว็บ HTML รุ่นแรก เก็บไว้อ้างอิงเท่านั้น
└── wrangler.jsonc           # ตั้งค่าขึ้นเว็บบน Cloudflare
```

## คำสั่ง

```powershell
npm install          # ติดตั้งครั้งแรก
npm run dev          # ดูเว็บในเครื่องที่ http://localhost:4321
npm run check:data   # ดูข้อมูลธุรกิจที่ยังรอยืนยัน
npm run build        # ตรวจข้อมูลแล้วสร้างเว็บไว้ที่โฟลเดอร์ dist
npx wrangler deploy  # ขึ้นเว็บจริงบน Cloudflare (ถามเจ้าของก่อนทุกครั้ง)
```

**push ขึ้น GitHub อย่างเดียวเว็บจะไม่เปลี่ยน** ต้อง `npm run build` แล้ว `npx wrangler deploy` ทุกครั้ง

## ข้อมูลและรูปต้นฉบับ

- เอกสารจากเจ้าของอยู่ที่ `C:\projects\inbox\doc\` และรูปอยู่ที่ `C:\projects\inbox\picture\` (อยู่นอก repo อ่านได้อย่างเดียว)
- ข้อมูลธุรกิจที่ยังไม่มีเอกสารยืนยันจะใส่เป็น `todo()` หรือ `unconfirmed()` ใน `src/data/site.ts` ห้ามแต่งขึ้นเอง
- ทุกหน้ายังใส่ `noindex` (`site.indexable = false`) จนกว่าข้อมูลจริงครบและเจ้าของอนุมัติ

## หมายเหตุ

- Vercel (wcp-web.vercel.app) เลิกใช้แล้ว เป็นเวอร์ชันเก่าที่ไม่อัปเดต `vercel.json` เหลือไว้เฉยๆ
