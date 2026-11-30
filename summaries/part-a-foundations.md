# Part A — Foundations (บท 1–5)

โน้ตย่อจากการอ่านเอง เน้นแนวคิดหลักและ "ทำไม" ไม่ใช่ท่องจำ ศัพท์เทคนิคคงภาษาอังกฤษ

## บท 1 — Introduction
- **Security ไม่ใช่ absolute** ต้องนิยามด้วย threat model = asset + adversary + capability + goal คำถาม "ระบบนี้ปลอดภัยไหม" ไม่สมบูรณ์จนกว่าจะระบุว่า "ปลอดภัยจากใคร ที่ทำอะไรได้"
- **CIA triad**: Confidentiality, Integrity, Availability — control หลายอย่างแลกขากันเอง (เช่นเข้ารหัสเพิ่ม C แต่กู้คืนยากขึ้นกระทบ A)
- **Security vs Privacy**: security จำเป็นแต่ไม่พอสำหรับ privacy ระบบที่ปกป้องข้อมูลที่ไม่ควรเก็บตั้งแต่แรก = security ผ่าน privacy พัง
- **Risk = likelihood × impact** vulnerability ที่ไม่มี threat actor = risk เป็นศูนย์ ตอบสนอง risk ได้ 4 แบบ: mitigate / transfer / avoid / accept

## บท 2 — Authentication
- ปัจจัยยืนยันตัวตน: know / have / are (biometric) — "independent" จริงต่อเมื่อ compromise อันหนึ่งไม่ช่วย compromise อีกอัน
- **เก็บ password ต้องใช้ slow KDF** (Argon2id, bcrypt, scrypt) ไม่ใช่ fast hash เพราะ GPU ยิง fast hash ได้พันล้าน/วินาที
- **Salt** เก็บ plaintext ได้ ไม่ใช่ความลับ หน้าที่คือทำให้ทุก hash ไม่ซ้ำ → rainbow table ใช้ไม่ได้ ต้อง crack ทีละคน
- **Biometric เป็น identifier ไม่ใช่ secret** เปลี่ยนไม่ได้เมื่อรั่ว เหมาะกับ local trusted device ไม่ใช่ remote shared secret
- **Passkey/FIDO2** กัน phishing เพราะ signature ผูกกับ origin เว็บปลอมขอ signature ของเว็บจริงไม่ได้

## บท 3 — Authorization
- แยก **policy** (ใครควรเข้าถึงอะไร) ออกจาก **mechanism** (บังคับใช้ยังไง)
- โมเดลตามว่า "ใครตัดสิน": MAC (ระบบ), DAC (เจ้าของ resource), RBAC (ตาม role), ABAC (ตาม attribute)
- **ACL vs Capability**: ACL เก็บตาม object (ตอบ "ใครเข้าถึงสิ่งนี้ได้"), capability เก็บตาม subject (ตอบ "คนนี้เข้าถึงอะไรได้") — revoke bearer token ยากเพราะสิทธิติดตัวผู้ถือ ไม่เช็กกับ list
- **Bell–LaPadula** (no read up / no write down) ปกป้อง confidentiality; **Biba** กลับกัน ปกป้อง integrity

## บท 4 — Auditing
- Log ที่ใช้ได้ต้องบันทึกทั้ง success และ failure — การบุกที่สำเร็จคือ operation ที่สำเร็จ ถ้า log แต่ failure จะมองไม่เห็น
- **ส่ง log ออกนอกเครื่องทันที** (append-only) เพราะเครื่องที่ถูก compromise แล้ว log บนเครื่องถูกแก้ได้
- Detection: signature (รู้จักของเดิม) vs anomaly (ผิดปกติ) — **base-rate fallacy**: ถ้า attack เกิดน้อยมาก แม้ detector แม่น 99% alert ส่วนใหญ่ก็ยัง false; ตัวเลขที่สำคัญคือ precision ไม่ใช่ accuracy
- **DMZ → internal ปฏิเสธโดย default** กันไม่ให้เซิร์ฟเวอร์สาธารณะที่ถูกยึดกลายเป็นทางเข้า internal

## บท 5 — Integrity
- แยก **data integrity** (ข้อมูลไม่ถูกแก้) กับ **system integrity** (ระบบทำตามที่ควร)
- Hash 3 คุณสมบัติ: pre-image, 2nd pre-image, collision — **collision แตกก่อน** ที่ขอบเขต birthday 2^(n/2); MD5/SHA-1 แตกแล้ว ห้ามใช้เซ็น
- **Checksum ข้าง download ไม่พิสูจน์ว่าไม่ถูกแก้** คนที่แก้ไฟล์ได้ก็แก้ checksum ได้ ต้องมี path อิสระ (signature/ช่องทางแยก)
- **MAC vs Signature**: อยากได้ non-repudiation (พิสูจน์ต่อบุคคลที่สามว่าใครเซ็น) ต้องใช้ digital signature; MAC ใช้ shared secret ทั้งสองฝ่ายทำได้
