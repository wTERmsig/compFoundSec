# Lab roadmap — ทำ Activity ไหน หลังเรียนบทไหน

**กุญแจ: เลข Activity = เลขบท (Chapter)** ไม่ใช่ลำดับ 1-2-3-4
หนังสือตั้งชื่อ lab ตามบทที่มันฝึก บทที่ไม่มี lab ก็ข้ามเลขไป จึงเห็นเป็น 2, 6, 6b, 7, 8, 9, 11, 13

| ลำดับทำ | เรียนจบ (lecture) | บท | Activity | ไฟล์ handout | ฝึกอะไร |
|---|---|---|---|---|---|
| 1 | A3, A4 | 2 Authentication | **Activity 2** | activity-02-passwords | crack password ด้วย dictionary, bcrypt, salt |
| 2 | B1, B2, B3 | 6 Cryptography | **Activity 6** | activity-06-crypto | openssl, symmetric/asymmetric, hashing |
| 3 | B3 | 6 (PKI) | **Activity 6b** | activity-06b-pki | สร้าง CA, cert, ตรวจ chain |
| 4 | B4, B5 | 7 Software Security | **Activity 7** | activity-07-webserver | harden เซิร์ฟเวอร์ที่ตั้งใจทำไม่ปลอดภัย |
| 5 | B6 | 8 Network Security | **Activity 8** | activity-08-nmap | nmap/tcpdump — *เป้าหมายที่ได้รับอนุญาตเท่านั้น* |
| 6 | B7 | 9 Digital Forensics | **Activity 9** | activity-09-forensics | ดึง GPS จาก EXIF, กู้ไฟล์จาก disk image |
| 7 | C1, C2 | 11 Buffer Overflow | **Activity 11** | activity-11-bufferoverflow | stack smashing, objdump, craft exploit |
| 8 | C4 | 13 Physical Security | **Activity 13** | activity-13-physical | เชิงแนวคิด + lab bonus |

บทที่ไม่มี lab (เรียน/ฟังอย่างเดียว): 1, 3, 4, 5, 10 (AI/ML), 12 (Input Validation), 14 (Malware), 15 (Cloud)

## หมายเหตุเรื่องเสียงติว (D1/D2)
ตอนเสียง D1/D2 จับ Activity รวม **ตามประเภท** ไม่ใช่ตามลำดับทำ:
- **D1** = Activity 2, 6, 6b, 7, 8 (password, crypto, PKI, web, nmap)
- **D2** = Activity 9, 11, 13 (forensics, buffer overflow, physical)

จะฟัง D1/D2 เพื่อปูภาพรวมก่อนก็ได้ แต่ตอนลงมือจริงให้ไล่ตามตารางลำดับข้างบน (ตามบท)

## ไฟล์ handout ของแต่ละ Activity
อยู่ใน `assets/student-package/handouts/` (ไม่ได้ขึ้น GitHub — เป็นของผู้เขียน)
หรือโหลดจากหน้าทางการ: https://www.cp.eng.chula.ac.th/~krerk/books/ComputerSecurity/
