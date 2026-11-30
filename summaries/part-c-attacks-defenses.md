# Part C — Attacks & Defenses (บท 11–15)

โน้ตย่อจากการอ่านเอง ศัพท์เทคนิคคงภาษาอังกฤษ บทกลุ่มนี้มี lab เยอะสุด (ดู `lab/ROADMAP.md`)

## บท 11 — Buffer Overflow
- **เขียนเกิน buffer ถึง return address ได้** เพราะ buffer เติมไปทาง address สูง ส่วน saved frame pointer + return address อยู่ถัดขึ้นไปบน stack เดียวกัน C/C++ ไม่เช็ก bound
- แยก **overwrite data** กับ **overwrite code pointer** (return address, function pointer, vtable, GOT)
- การป้องกันและคำตอบของมัน: **canary** (กันถ้าการ overflow ต้องข้าม canary — แต่ไม่กัน function-pointer/heap), **NX/DEP** (stack รันไม่ได้ → ตอบด้วย **ROP** ใช้โค้ดเดิมที่ลงท้าย ret), **ASLR** (แต่ leak pointer เดียวพังทั้ง segment)
- **ภาษา memory-safe ลบปัญหาทั้ง class**; lab ปิด protection (`-fno-stack-protector -no-pie`) เพื่อให้เห็นกลไกชัด

## บท 12 — Input Validation
- ประโยคเดียวที่อธิบายทุก injection: **data ที่ผู้โจมตีป้อนไปถึง interpreter แล้วถูก parse เป็นคำสั่งแทนที่จะเป็นค่า**
- **Validate ตอน input (allowlist), encode ตอน output ตาม context**; allowlist ดีกว่า denylist เพราะ fail closed (enumerate สิ่งที่ต้องการได้ แต่ enumerate ทุก attack ไม่ได้)
- **Parameterized query ปลอดภัยไม่ว่า input เป็นอะไร** เพราะ parse statement ก่อน bind data — parameter เปลี่ยน parse tree ไม่ได้ ไม่ต้อง escape ให้พลาด
- **XSS ทำลาย CSRF defense ทุกแบบ** เพราะ script รันใน origin เรา อ่าน anti-CSRF token ได้ → แก้ XSS ก่อน

## บท 13 — Physical Security
- **เข้าถึงทางกายภาพได้ = เอาชนะ software control** (evil maid, cold boot, BadUSB)
- **Deter / delay / detect / respond** ไม่สมบูรณ์ถ้าไม่วัดเวลา: delay มีประโยชน์ต่อเมื่อ "นานกว่า" response time
- **Cold-boot attack**: DRAM ค้างข้อมูลหลังตัดไฟหลายวินาที (นานขึ้นถ้าทำให้เย็น) อ่าน key ออกได้หลัง reboot เร็ว ๆ
- **เข้ารหัส disk ตั้งแต่วันแรก** → การทำลายข้อมูลกลายเป็นทำลาย key (เร็ว ตรวจสอบได้ ทำได้แม้ไดรฟ์พังจนเขียนทับไม่ได้)
- **Insider ไม่สนใจ perimeter control** มี credential อยู่แล้ว ต้องใช้มาตรการเชิงกระบวนการ (least privilege, separation of duties)

## บท 14 — Malware
- จำแนกตามพฤติกรรม: virus (ต้องมี host file ให้รัน) vs worm (แพร่เองผ่านเครือข่าย) + trojan, ransomware, rootkit, botnet, APT
- **Polymorphism ทำให้ signature-only ตาย** โค้ดเปลี่ยน byte ทุกการติดเชื้อ ไม่มี signature คงที่ให้ match
- **มัลแวร์ที่ซ่อนตัว มักโผล่ที่ persistence mechanism** (run key, service, scheduled task) เพราะต้องเหลืออะไรไว้เพื่อรอด reboot
- Control ที่ตัดสินผล ransomware มากสุด = **backup ที่ทดสอบแล้ว + offline/immutable** เข้าไม่ถึงจาก credential ที่ถูกยึด

## บท 15 — Cloud Security
- **Shared responsibility**: data, identity/access policy, configuration เป็นของลูกค้าเสมอทุกระดับบริการ
- **IAM คือ perimeter ใหม่** ไม่มีขอบเครือข่าย API call ที่มี credential ถูกต้องจากที่ไหนก็เหมือน legit → identity คือเส้นแบ่ง
- **SSRF → instance metadata (169.254.169.254) → role credential** = แพทเทิร์น Capital One
- **Container ไม่ใช่ VM**: แชร์ kernel กับ host → kernel vuln = container escape; VM มี kernel ของตัวเองหลัง hypervisor
