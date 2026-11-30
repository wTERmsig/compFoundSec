# Computer Security: The Foundations — Labs & Notes

Repo เก็บงาน lab, ผลการทดลอง, และบันทึก/วิเคราะห์ประกอบ class activities ของหนังสือ *Computer Security: The Foundations* โดย Krerk Piromsopa, Ph.D. (Chulalongkorn University)

อ้างอิง: https://www.cp.eng.chula.ac.th/~krerk/books/ComputerSecurity/

เนื้อหาหนังสือ สไลด์ และไฟล์ตัวอย่างเป็นลิขสิทธิ์ของผู้เขียน ไม่ได้รวมไว้ใน repo นี้ — โหลดจากหน้าอ้างอิงด้านบน

## โครงสร้าง

```
summaries/     บันทึกและวิเคราะห์แต่ละบท (แนวคิดหลัก + เหตุผล)
  part-a-foundations.md                 บท 1–5   threat model, auth, authz, audit, integrity
  part-b-crypto-software-network.md     บท 6–10  crypto, software, network, forensics, AI/ML
  part-c-attacks-defenses.md            บท 11–15 buffer overflow, injection, physical, malware, cloud

lab/           environment และงาน lab
  ROADMAP.md     ลำดับ Activity ตามบท (Activity number = chapter number)
  run-lab.sh     เข้า lab container
  Dockerfile     image amd64 (debian + gcc, gdb, openssl, nmap, sleuthkit, testdisk)
  Vagrantfile    ทางเลือก VM (networking จริงสำหรับ Activity 8/13)
  README.md      วิธีใช้ lab
```

## Lab

```sh
cd lab
docker build --platform linux/amd64 -t seccourse-lab:amd64 .   # ครั้งแรก
./run-lab.sh
```

Activity เรียงตามบท (ไม่ใช่ 1-2-3-4) — ดู [`lab/ROADMAP.md`](lab/ROADMAP.md)
ไฟล์ starter ของแต่ละ activity โหลดจาก [companion site](https://www.cp.eng.chula.ac.th/~krerk/books/ComputerSecurity/) วางใน `lab/starter-files/`

## หมายเหตุ

Lab มีเทคนิคโจมตีจริงเพื่อการศึกษาเชิงป้องกัน ใช้ได้เฉพาะเครื่อง/เป้าหมายที่เป็นเจ้าของหรือได้รับอนุญาต การสแกนหรือเข้าถึงโดยไม่ได้รับอนุญาตผิดกฎหมาย
