# NEWTJ WAR — แผนพัฒนา (Roadmap)

โครงสร้างปัจจุบัน: ไฟล์เดียว `esp` (สคริปต์ Roblox) ประกอบด้วย 3 ระบบ — ESP (Aura + Name), FPS Optimizer, และเมนู GUI

## หลักการยาว ๆ
- เก็บไฟล์ `esp` เป็น single source of truth — **ห้าม** workflow ใดเขียนทับโค้ดอัตโนมัติ
- CI ตรวจ syntax ทุก push/PR (`luac -p`) เพื่อไม่ให้โค้ดเสียขึ้น main
- ทุกค่าที่ script แก้ในเกม (Lighting/Terrain/เอฟเฟกต์) ต้องเก็บของเดิมไว้และ restore ได้เสมอ

## Phase 1 — เสถียรภาพ (ตอนนี้)
- [x] ESP ตามผู้เล่นไม่ตกหล่น (retry รอ Head, hook `CharacterAppearanceLoaded`, catch-all refresh)
- [x] FPS Boost พร้อม restore ค่าเดิม
- [x] เมนูลากได้ + สวิตช์ + มิเตอร์ FPS + ปุ่มย่อ + UNLOAD
- [x] CI ตรวจ syntax แทน workflow เขียนทับไฟล์
- [ ] ยิง `NEWTJ_AURA_STOP` อัตโนมัติเมื่อ LP ออกจากเกม/respawn ที่ทำให้ state ค้าง

## Phase 2 — ฟีเจอร์ ESP
- [x] แสดง `DisplayName` (fallback เป็น `Name`) + ระยะห่าง (studs) ในป้ายชื่อ
- [x] ตัวเลือก ESP เพิ่ม: Box/Chams(Aura)/Tracer/Team Check (ซ่อนเพื่อนร่วมทีม)
- [x] Hitbox viewer (พอร์ตแนวคิดจาก Client-test `HitboxDebugVisualizer` เป็นกล่อง client-side รอบตัวเป้า — แสดงภาพเท่านั้น ไม่แก้ hitbox จริงของเกม)
- [ ] ตรวจ role แบบหลายเกม (คลังรูปแบบ weapon ต่อเกม ไม่ล็อก MM2) — มี attribute-based role เบื้องต้น (Role/RoleName/Job) แสดงในป้ายชื่อแล้ว
- [ ] ปรับสี/ขนาด/ฟอนต์จากเมนูได้

## Phase 3 — เมนูและการตั้งค่า
- [x] บันทึก/โหลดการตั้งค่าผ่าน `getgenv().NEWTJ_CONFIG` (อยู่ทรงข้าม execute)
- [ ] Keybind เปิด/ปิดเมนูและ toggle แต่ละฟีเจอร์
- [ ] ธีมสีเมนูเลือกได้ + ปุ่ม preset (Max FPS / Balanced / Max Quality)
- [x] ตัวเลือก FPS Boost แบบเลือกรายการ (เช่น ปิดเฉพาะ particle แต่เก็บเงา) — ทำแล้ว: preset Max/Balanced/Off + ปุ่ม FPS scan (นับ Particle/Beam/Light/Decal) ทุกอย่าง reduce-not-delete และ restore ได้ครบ

## Phase 4 — คุณภาพโค้ดและการเผยแพร่
- [ ] แยกโมดูลย่อยในไฟล์เดียว (ESP / FPS / UI) ด้วยแบบแผนชัดเจน
- [ ] เพิ่ม luacheck ใน CI เติมเต็มนอกเหนือจาก `luac -p`
- [ ] Tag version (v1.0.0 …) และ changelog ต่อ release
- [ ] README ภาษาไทย: วิธีใช้, ปุ่มในเมนู, วิธี stop/unload
