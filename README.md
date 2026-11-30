# Computer Security: The Foundations — ชุดเรียนด้วยตัวเอง

จัดระเบียบเป็น 2 กลุ่ม: **ของที่ใช้จริง** (root) กับ **ต้นทางที่เอามาตัด** (`sources/`)

```
compFoundSec/
├── pack/        ← ใช้จริง: 34 แหล่งข้อมูลที่โหลดเข้า NotebookLM
├── lab/         ← ใช้จริง: environment ฝึกทำ lab (พร้อมรัน)
├── CompSec_Foundations_NotebookLM_Pack.zip   ← ใช้จริง: pack แบบ zip (ไว้ดาวน์โหลด/อัปซ้ำ)
├── AUDIO_PROGRESS.md   ← บันทึกสถานะการสร้างเสียง (เสร็จครบ 24 ตอน)
├── README.md    ← ไฟล์นี้
└── sources/     ← ต้นทาง: ของที่เอามา "ตัด/สกัด" ไม่ต้องใช้ประจำวัน
```

Notebook: https://notebook.google.com/notebook/1e898437-df9d-4bb4-8c91-45cf6842cb1f

---

## ✅ ของที่ใช้จริง

### `pack/` — 34 แหล่งข้อมูล NotebookLM
ทั้งหมดนี้ถูกโหลดเข้า notebook แล้ว

| กลุ่ม | ไฟล์ | มาจาก |
|---|---|---|
| **A1–A7** | บทที่ 1–5 (intro, auth, authz, audit, integrity) ตัดตามหัวข้อ | ตัดจากหนังสือ |
| **B1–B8** | crypto, software sec, network, forensics, AI/ML | ตัดจากหนังสือ |
| **C1–C6** | buffer overflow, input validation, physical, malware, cloud | ตัดจากหนังสือ |
| **D1–D3** | Activities + case study IMSI catcher (Appendix A, B) | ตัดจากหนังสือ |
| **G0** | Glossary | ตัดจากหนังสือ |
| **E1, E2** | Study guide (self-check + เฉลย), Reference cards | จาก `sources/student-package` |
| **S0, S1** | Supplement (สูตร/errata), Page map (ชี้หน้า+รูปสำคัญ) | เขียนเอง |
| **P0** | Audio prompts (24 ตอน) | เขียนเอง |
| **Q0, Q1, Q2** | Quiz prompts, Self-check prompts, Lab prompts | เขียนเอง |
| **L0** | Lab setup ของเครื่องนี้ | เขียนเอง |

### `lab/` — environment ฝึกทำ lab (พร้อมรัน)
Docker image `seccourse-lab:amd64` build + ทดสอบแล้ว ดูวิธีใช้ใน `lab/README.md`
```sh
cd lab && ./run-lab.sh
```
ข้างในมี: `run-lab.sh`, `Dockerfile`, `Vagrantfile`, `README.md`, และ `starter-files/`
(simple_web_server.py, exif-sample.jpg, disk.img 4GB, victim-2020, wordlist)

> หมายเหตุ: `lab/` หนัก ~4GB เพราะ `disk.img` ของ Activity 9 — เป็นของที่ใช้จริง ไม่ใช่ขยะ

### `CompSec_Foundations_NotebookLM_Pack.zip`
= `pack/` ทั้งหมดแบบ zip ไว้ดาวน์โหลดหรืออัปโหลดเข้า notebook ใหม่ทีเดียว
ถ้าแก้ไฟล์ใน `pack/` แล้วอยากให้ zip ตรงกัน ให้ zip ใหม่

---

## 📦 `sources/` — ต้นทางที่เอามาตัด (เก็บไว้อ้างอิง)

| ไฟล์ | คืออะไร | เอาไปทำอะไร |
|---|---|---|
| `ComputerSecurity-TheFoundations.pdf` | หนังสือเล่มเต็ม 437 หน้า | ตัดเป็น A1–G0 ใน `pack/` |
| `student-package/` | ชุดเสริมของผู้เขียน (handouts, labs, starter-files, study guide, reference cards, LICENSE) | ดึง E1, E2 เข้า pack / ดึง Dockerfile + starter files ไป `lab/` |
| `student-package.zip` | ตัวเดียวกันแบบ zip (ต้นฉบับ) | archival |
| `work/` | ไฟล์กลางทางตอนตัด (full.txt, raw.txt, index.txt, captions.txt, notes.py, splits.tsv) | ใช้ตอน build pack — `splits.tsv` คือช่วงหน้าที่ใช้ตัดแต่ละไฟล์ |

ของใน `sources/` ไม่ต้องแตะระหว่างเรียน เก็บไว้เผื่ออยากตัดใหม่/ตรวจย้อน
`student-package/labs/` และ `starter-files/` ตัวจริงที่พร้อมใช้ถูก copy ไป `lab/` แล้ว
# compFoundSec
