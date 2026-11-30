# Part B — Cryptography, Software, Network, Forensics, AI/ML (บท 6–10)

โน้ตย่อจากการอ่านเอง ศัพท์เทคนิคคงภาษาอังกฤษ

## บท 6 — Cryptography
- **Kerckhoffs's principle**: ระบบต้องปลอดภัยแม้เปิดเผยทุกอย่างยกเว้น key
- **ห้าม ECB**: block เหมือนกัน → ciphertext เหมือนกัน โครงสร้างข้อมูลรอดผ่านการเข้ารหัส (ECB penguin) ค่า default ควรเป็น **AEAD** (AES-GCM / ChaCha20-Poly1305) ได้ทั้ง confidentiality + integrity
- **Public key** แก้ปัญหา key distribution แต่สร้างปัญหาใหม่คือ binding ("key นี้ของใคร") → แก้ด้วย certificate + PKI chain of trust
- **เซ็น hash ไม่เซ็นทั้งไฟล์**; **forward secrecy** = key รั่ววันนี้ไม่ถอด traffic เก่า (ephemeral DH)
- **PQC urgent เพราะ harvest-now-decrypt-later**: traffic ที่อัดวันนี้ถอดได้เมื่อมี quantum computer ข้อมูลที่ต้องลับยาว ๆ เสี่ยงแล้ว

## บท 7 — Software Security
- **STRIDE** กับ data-flow diagram: Spoofing, Tampering, Repudiation, Information disclosure, Denial of service, Elevation of privilege
- **ลบ feature = ลด attack surface** โค้ดที่ไม่มีไม่มี vulnerability — เป็น action คุ้มที่สุดอันหนึ่ง
- **Defense in depth** ต้องเป็นชั้นที่ล้มแยกกันจริง (WAF + parameterized query + least-privilege DB) ไม่ใช่ WAF 3 rule
- **Client-side check ไม่ใช่ security control**: อะไรที่ client ส่งได้ attacker ก็ส่งได้ ต้องเช็กซ้ำฝั่ง server
- Saltzer–Schroeder: least privilege, fail-safe defaults, economy of mechanism ฯลฯ

## บท 8 — Network Security
- จำ attack ตาม OSI layer: L2 ARP spoof / L3 IP spoof, BGP hijack / L4 SYN flood, session hijack / L7 DNS poisoning
- **โปรโตคอลหลักไม่ authenticate ผู้ส่ง**: IP header ไม่ยืนยัน source → IP spoof ทำได้ ยิ่งถ้าเครือข่ายไม่ทำ egress filter (BCP 38)
- **SYN flood asymmetry**: SYN หนึ่งอันแทบไม่มีต้นทุนฝั่ง attacker แต่กิน state ฝั่ง server; **SYN cookie** เข้ารหัส state ไว้ใน sequence number ไม่เก็บ state จนกว่า ACK กลับ
- **Amplification** (DNS/NTP/memcached) ขยาย traffic สำหรับ volumetric DDoS
- Control ที่ลดค่าของ MITM มากสุด = **end-to-end encryption** (relay ได้แต่อ่าน/แก้ไม่ได้)

## บท 9 — Digital Forensics
- **Order of volatility**: เก็บของที่ระเหยง่ายก่อน — register/cache → RAM → network/process → disk → archival
- **Hash ตอน acquisition** แล้ว re-verify ทุกการส่งมอบ = หลักฐานว่า copy เหมือนต้นฉบับ (chain of custody); ใช้ write blocker
- **ไฟล์ที่ลบมักกู้ได้บน HDD** (ลบแค่ free cluster ข้อมูลยังอยู่จน overwrite) แต่ **SSD** TRIM/wear leveling ลบ block ได้โดย OS ไม่สั่ง
- **Normalize เป็น UTC ก่อนวิเคราะห์** clock/timezone ต่างกันทำ timeline ผิดลำดับ ซึ่งมักคือทั้งคดี

## บท 10 — AI / ML Security
- 4 boundary ที่โดนโจมตีได้: training data, training process, model artifact, inference API
- **Backdoor model ผ่าน accuracy test ได้** เพราะทำตัวปกติทุก input ยกเว้นตัวที่มี trigger (ซึ่ง test set ไม่มี)
- **Prompt injection เชิงโครงสร้างเหมือน SQL injection** (data ถูกตีความเป็น control) แต่แก้ยากกว่าเพราะ natural language ยังไม่มี parameterization แยกช่อง
- **Lethal trifecta** ของ LLM agent: เข้าถึง private data + รับ untrusted content + act/สื่อสารออกนอกได้ — สามอย่างรวมกันถึงอันตราย
