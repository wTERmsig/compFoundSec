# Computer Security: The Foundations — บันทึกการเรียนด้วยตัวเอง

สนใจด้าน **computer security** อยู่แล้ว เลยไปเจอหนังสือ *Computer Security: The Foundations* ของ **Krerk Piromsopa, Ph.D.** (Chulalongkorn University) ที่เปิดให้อ่านฟรี เลยหยิบมาเรียนและฝึกทำ lab เอง repo นี้คือสรุปที่เขียนเองระหว่างอ่าน + environment ที่ตั้งไว้ฝึกทำ class activities

📖 หนังสือ/แหล่งอ้างอิงทางการ: https://www.cp.eng.chula.ac.th/~krerk/books/ComputerSecurity/

> หมายเหตุ: repo นี้ **ไม่มีตัวหนังสือหรือสไลด์** — นั่นเป็นลิขสิทธิ์ของผู้เขียน ถ้าอยากได้ตัวเต็มโหลดจากหน้าทางการด้านบน ที่อยู่ในนี้คือโน้ตสรุปที่เขียนเอง กับสคริปต์ตั้ง lab

## มีอะไรใน repo นี้

```
├── summaries/     สรุปแต่ละ part เขียนเองจากการอ่าน (แนวคิดหลัก + "ทำไม")
│   ├── part-a-foundations.md                 บท 1–5  (threat model, auth, authz, audit, integrity)
│   ├── part-b-crypto-software-network.md     บท 6–10 (crypto, software, network, forensics, AI/ML)
│   └── part-c-attacks-defenses.md            บท 11–15 (buffer overflow, injection, physical, malware, cloud)
└── lab/           environment ฝึกทำ class activities
    ├── ROADMAP.md     เรียนจบบทไหน → ทำ Activity ไหน (Activity# = Chapter#)
    ├── run-lab.sh     เข้า lab container คำสั่งเดียว
    ├── Dockerfile     image amd64 (debian + gcc, gdb, openssl, nmap, sleuthkit, testdisk ฯลฯ)
    ├── Vagrantfile    ทางเลือก VM (networking จริงสำหรับ Activity 8/13)
    └── README.md      วิธีใช้ lab เต็ม ๆ
```

## สรุป (summaries/)
โน้ตย่อแนวคิดหลักของแต่ละบท เขียนด้วยคำตัวเอง ไม่ได้คัดลอกหนังสือ — ใช้ทบทวนก่อนสอบ/สัมภาษณ์
หนังสือแบ่งเป็น 15 บท จัดเป็น 3 part: A = รากฐาน, B = การป้องกันเชิงเทคนิค, C = การโจมตีและการป้องกัน

## Lab (lab/)
หนังสือมี class activities ให้ลงมือทำจริง ผมตั้ง Docker image ไว้ให้ครบเครื่องมือ รันได้แม้บน Apple Silicon (build เป็น amd64 ให้ตรงกับใบงาน x86-64)

```sh
cd lab
docker build --platform linux/amd64 -t seccourse-lab:amd64 .   # ครั้งแรก
./run-lab.sh
```

**Activity เรียงตามบท** (ไม่ใช่ 1-2-3-4) ดูลำดับใน [`lab/ROADMAP.md`](lab/ROADMAP.md)
ไฟล์ starter ของแต่ละ activity เป็นของผู้เขียน โหลดจาก [companion site](https://www.cp.eng.chula.ac.th/~krerk/books/ComputerSecurity/) แล้ววางใน `lab/starter-files/`

## ⚠️ ความปลอดภัย & ลิขสิทธิ์
- Lab มีเทคนิคโจมตีจริงเพื่อการศึกษาเชิงป้องกัน ทำได้เฉพาะเครื่อง/เป้าหมายที่เราเป็นเจ้าของหรือได้รับอนุญาต การสแกน/เข้าถึงโดยไม่ได้รับอนุญาตผิดกฎหมาย
- เนื้อหาหนังสือ สไลด์ และไฟล์ตัวอย่างเป็นลิขสิทธิ์ของ Krerk Piromsopa — repo นี้ไม่ได้ redistribute สิ่งเหล่านั้น มีแต่งานที่ผมเขียน/ตั้งค่าเอง เครดิตหนังสือต้นทางตามลิงก์ด้านบน
