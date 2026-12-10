# Handoff: เว็บ World Class Plastic

สรุปเซสชัน อัปเดตล่าสุด 2026-12-10 สำหรับเปิดเซสชันใหม่ อ่านไฟล์นี้คู่กับ `CLAUDE.md`, `AGENTS.md` และ `task.md`

## คนที่เกี่ยวข้อง

- **ผู้ใช้ที่คุยกับ AI** คือที่ปรึกษา (consultant) ใช้ Next.js เป็น แต่เลือก Astro ให้โปรเจกต์นี้
- **คนที่จะดูแลเว็บจริง** คือเจ้าของธุรกิจ ไม่รู้เทคนิค สั่งงาน AI อย่างเดียว ระบบต้องกันพลาดไว้ให้
- คุยเป็นภาษาไทย

## สถานะตอนนี้

- เว็บจริง: https://wcp-web.worldclassplastic.workers.dev (Cloudflare Worker `wcp-web` บัญชี World Class Plastic) **push ไม่ได้ขึ้นเว็บให้** ต้อง `npm run build` แล้ว `npx wrangler deploy` ขึ้นล่าสุด 2026-11-23 (ตรงกับ `aa615eb`) Vercel (wcp-web.vercel.app) เป็นบัญชีคนอื่น ค้างเวอร์ชันก่อน 22 พ.ย. ไม่มี GTM เจ้าของสั่งให้ทิ้งไว้
- ดูในเครื่อง: `npm install` แล้ว `npm run build` และ `npx astro preview --port 4321` เปิด http://localhost:4321
- `main` มี commit คู่มือ/ตั้งค่าที่ยังไม่ได้ push (ไม่เปลี่ยนหน้าเว็บ) ถามเจ้าของก่อน push
- งานหลังเซสชันก่อน (push ขึ้น main แล้วทั้งหมด)
  - 2026-11-22: ยืนยันหน้าเกี่ยวกับเรา และบริการออกแบบโลโก้/แพ็กเกจจิ้งฟรีสำหรับ OEM · บทความ "ถุงขยะดำมีกี่เกรด" (`black-trash-bag-grades`) · `/llms.txt` สรุปข้อมูลบริษัทให้ AI อ่าน · Google Tag Manager `GTM-TT8M8VBQ` ทุกหน้า (ตั้งที่ `site.gtmId`) · `wrangler.jsonc` สำหรับขึ้นเว็บบน Cloudflare Workers (ใช้งานจริงแล้ว)
  - 2026-11-23: **ออกแบบหน้าแรกใหม่ตามแบบของเจ้าของ เปลี่ยนธีมทั้งเว็บเป็นดำ-ส้มทอง** h1 ใหม่ "โรงงานผลิตถุงขยะรีไซเคิลคุณภาพสูง" ใช้รูปสินค้าแบรนด์ SUMO (`public/images/sumo/`) และรูปโรงงานจริง เอาแถบบนสุดออก ไอคอนหน้าแรกเป็นสีทอง (`src/components/Icon.astro`) การ์ดถุงรีไซเคิลในหน้าแรกเปลี่ยนเป็นถุงขยะดำหูหิ้ว
- **branch `custom-domain` (ยังไม่ merge)** commit `7a1a4ab` เปลี่ยนที่อยู่เว็บเป็น `https://worldclassplastic.co.th` ใน `astro.config.mjs` และ `site.url` **รอ THNIC อนุมัติโดเมนก่อน (คาดว่าอนุมัติ 11 ธ.ค. 2569)** ห้าม merge จนกว่าโดเมนใช้งานได้ และต้องถามก่อน
- branch `cloudflare-llms` และ `homepage-redesign` merge เข้า main แล้ว ไม่มีอะไรค้าง
- `task.md` ยังเป็นฉบับ 2026-11-22 (อ้าง branch `astro-site` ที่ไม่มีแล้ว) ควรอัปเดตตาม handoff นี้
- README.md ยังอธิบายโครงสร้าง HTML เดิม ต้องอัปเดตทีหลัง (ถามผู้ใช้ก่อน)

## สิ่งที่ตัดสินใจแล้ว

| เรื่อง | ข้อสรุป |
|---|---|
| เทคโนโลยี | **Astro 7.4** (static) + CSS ธรรมดา ไม่ใช้ Tailwind / React / Next.js เพราะเจ้าของสั่ง AI เอง ต้องให้พังยากที่สุด |
| โครงเว็บ | หลายหน้า ไม่ใช่หน้าเดียวแบบ mockup เดิม (17 หน้า ดูรายการด้านล่าง) |
| ภาษา | ไทยก่อน ภาษาอังกฤษสำหรับลูกค้าส่งออกค่อยทำทีหลัง |
| ช่องทางติดต่อ | **LINE อย่างเดียว ไม่มีแบบฟอร์ม** + ปุ่มโทร ลิงก์ LINE ทุกลิงก์ต้องเปิดแท็บใหม่ |
| LINE | บัญชี **ส่วนตัว** (ยังไม่ใช่ LINE OA) `https://line.me/ti/p/mVLJ2wja5-` ถอดจาก QR `inbox\picture\line.jpg` เลยพิมพ์ข้อความรอไว้ให้ลูกค้าไม่ได้ ถ้าได้ LINE OA @ID ให้ใส่ `site.contact.lineOaId` |
| ธีม | **ดำ-ส้มทอง** (เปลี่ยน 2026-11-23 ตามแบบของเจ้าของ) ดำ `#1a1a1a` แถบเมนู/footer `#111111` ส้มทองปุ่มหลัก `#f5a01a` ไอคอนทอง `#c9a227` ฟอนต์ Prompt + Sarabun เขียวใช้เฉพาะสีประจำสินค้า แดงใช้เฉพาะถุงติดเชื้อ ค่าสีอยู่ใน `src/styles/global.css` |
| หน้าแรก | h1 = "โรงงานผลิตถุงขยะรีไซเคิลคุณภาพสูง" จุดเด่น 4 ข้อ สินค้า 5 กลุ่ม ขั้นตอนผลิต 5 ขั้น กลุ่มลูกค้า เหตุผลที่เลือกเรา แถบ OEM บทความ ปุ่ม LINE ปิดท้าย |
| วัดผล | Google Tag Manager `GTM-TT8M8VBQ` (เปลี่ยนที่ `site.gtmId` ที่เดียว) |
| โดเมน | `worldclassplastic.co.th` จดที่ THNIC คาดว่าอนุมัติ 11 ธ.ค. 2569 จะใช้ Cloudflare เตรียมไว้ใน branch `custom-domain` |
| ฉลากเขียว | **บริษัทไม่มีฉลากเขียว** ห้ามอ้างบนเว็บ หน้าสินค้าชื่อ "ถุงขยะรีไซเคิล" `/products/recycled-bags` |
| SEO | ทุกหน้าใส่ `noindex` จนกว่าข้อมูลจริงครบ (`site.indexable = false`) |
| commit | **ข้อความ commit เป็นภาษาไทยเท่านั้น** (กฎอยู่ใน CLAUDE.md และ AGENTS.md) |
| push | **ถามก่อน push ขึ้น main ทุกครั้ง** การอนุญาตครั้งก่อนไม่นับเป็นการอนุญาตครั้งต่อไป |
| mockup เดิม | ย้ายไป `archive/html-mockup/` ไม่ได้ deploy เคยเสนอทำ `/mockup` ให้ดูได้ แต่ผู้ใช้ยังไม่ตอบ |

## ข้อมูลธุรกิจ

ข้อมูลทั้งหมดอยู่ที่ `src/data/site.ts` และ `src/data/products.ts` ใช้ `confirmed()` / `unconfirmed()` / `todo()` ข้อมูลที่ยังไม่ยืนยันจะไฮไลต์เหลืองบนเว็บ และจะไม่ถูกใส่ใน JSON-LD ดูรายการค้างทั้งหมดด้วย `npm run check:data` (เหลือประมาณ 37 จุด)

- **ยืนยันแล้ว (ในแชต):** ข้อมูลหน้าเกี่ยวกับเรา, บริการออกแบบโลโก้และแพ็กเกจจิ้งฟรีสำหรับ OEM, กำลังผลิต 6+ ตัน/วัน, 330,000+ ใบ/วัน, 300+ กระสอบ/วัน (ตัวเลข 3 ตัน/วัน ในสไลด์เก่าเป็นข้อมูลเก่า), ลิงก์และ QR LINE
- **ยังไม่ยืนยัน (มาจากสไลด์เดิมหรือ brief):** ชื่อบริษัท, เบอร์ 061-968-2828, Facebook, ตะกร้าเขียว, e-Form D, ตารางขนาดถุงดำ (สไลด์ถึง 40×60 แต่ brief ถึง 45×60), ขั้นตอน/มัดจำ/MOQ ของ OEM, เงื่อนไขส่งออก, ประวัติบริษัท
- **ยังไม่มีเลย:** ที่อยู่, เลขผู้เสียภาษี, อีเมล, เวลาทำการ, ลิงก์ Google Maps (กล่องแผนที่ในหน้าติดต่อยังว่าง), ตารางสเปกถุงแดง ถุงรีไซเคิล ถุงแยกสี, Spec Sheet PDF
- `C:\projects\inbox\doc\` ยังว่าง สร้างโฟลเดอร์ 01–09 และเช็กลิสต์ `00-เช็กลิสต์สิ่งที่ต้องเตรียม.md` ไว้ให้เจ้าของใส่ข้อมูลแล้ว

## หน้าเว็บ (17 หน้า)

`/` · `/products` · `/products/biohazard-bags` · `/products/recycled-bags` · `/products/heavy-duty-black-bags` · `/products/color-coded-bags` · `/oem` · `/export` · `/about` · `/contact` (QR LINE + แผนที่ + ข้อมูลออกใบกำกับภาษี) · `/knowledge` + หมวด 4 หมวด · บทความ 2 เรื่อง (`how-to-choose-trash-bag-size`, `black-trash-bag-grades`) · `404` · `robots.txt` · `llms.txt` · sitemap

## ไฟล์สำคัญ

| ไฟล์ | ใช้ทำอะไร |
|---|---|
| `src/data/site.ts` | ข้อมูลติดต่อ ตัวเลข ใบรับรอง `lineLink()` `indexable` |
| `src/data/products.ts` | สินค้า 4 กลุ่ม + ตารางสเปก |
| `src/data/knowledge.ts` | หมวดบทความ 4 หมวด |
| `src/content/knowledge/*.md` | บทความ ตรวจ frontmatter ด้วย schema ใน `src/content.config.ts` |
| `src/styles/global.css` | สีและสไตล์หลัก (`--primary`, `--gold-soft` ฯลฯ) |
| `src/components/Icon.astro` | ไอคอนสีทองในหน้าแรก |
| `src/pages/llms.txt.ts` | สร้าง `/llms.txt` สรุปข้อมูลบริษัทให้ AI |
| `wrangler.jsonc` | ตั้งค่าขึ้นเว็บบน Cloudflare Workers (static จาก `dist`) |
| `tools/check-data.mjs` | ตรวจข้อมูลค้าง ถ้า `indexable = true` แต่ยังค้าง build จะไม่ผ่าน |
| `tools/crop-images.ps1` | ครอปรูปจาก `inbox\picture` ไป `public/images/` |
| `task.md` | รายการงานที่ต้องทำ |
| `AGENTS.md` | กฎสำหรับ AI ทุกตัว + สูตรเขียนบทความ |

## งานถัดไป

1. THNIC จะอนุมัติ `worldclassplastic.co.th` วันที่ 11 ธ.ค. 2569 (ตรวจว่าใช้งานได้จริง) แล้วผูกโดเมนกับ Cloudflare (เจ้าของเลือกใช้ Cloudflare) และถามก่อน merge `custom-domain` เข้า main
2. ผูกโดเมนกับ Worker `wcp-web` (Custom Domain) หลัง Cloudflare zone active แล้ว merge `custom-domain` แล้ว deploy ใหม่ (ถามก่อน)
3. อัปเดต `task.md` ให้ตรงกับสถานะจริง
4. รอข้อมูลจากเจ้าของ ลำดับแรกคือที่อยู่ ลิงก์ Google Maps เลขผู้เสียภาษี และตารางสเปก
5. อัปเดต README.md ให้ตรงกับ Astro (ถามก่อน เพราะผู้ใช้แก้ค้างไว้)
6. รายการอื่นดูใน `task.md`

## ข้อควรรู้ทางเทคนิค

- Windows ล็อกโฟลเดอร์ทำให้ `git mv` ทั้งโฟลเดอร์ไม่ได้ ให้ย้ายทีละไฟล์
- ถ้าจะถ่ายภาพหน้าจอด้วย Edge headless (`--screenshot`) ความกว้างขั้นต่ำประมาณ 500px ถ้าจะเช็คมือถือ 390px ให้ใช้ iframe กว้าง 390px ในหน้า HTML ทดสอบ
- เครื่องไม่มี Python มี Node 24 (รัน `.ts` ได้ตรงๆ)
- `astro.config.mjs` ใช้ `build.format: 'file'` และ `wrangler.jsonc` ใช้ `html_handling: auto-trailing-slash` ทำให้ `/about` เปิด `about.html` ได้ (`vercel.json` เหลือไว้เฉยๆ ไม่ได้ใช้แล้ว)
- ห้ามแก้ไฟล์เดิมใน `C:\projects\inbox` (สร้างโฟลเดอร์และเช็กลิสต์ใหม่ได้ตามที่ผู้ใช้สั่ง)
