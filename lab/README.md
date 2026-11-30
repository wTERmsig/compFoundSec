# Lab environment — Computer Security: The Foundations

environment สำหรับฝึกทำ class activities ของหนังสือ **Build amd64** เพื่อให้ตรงกับใบงานที่เขียนสำหรับ x86-64 ทุกตัว (รวมถึง binary `victim-2020`) แม้รันบน Apple Silicon ก็ได้ผ่าน emulation

> ลำดับว่าเรียนจบบทไหนแล้วทำ Activity ไหน ดู **[ROADMAP.md](ROADMAP.md)**

## เริ่มใช้

```sh
cd lab
./run-lab.sh            # เข้า shell ใน container, starter files อยู่ที่ /opt/lab
```

ต้องเปิด Docker ก่อน ครั้งแรก build image ด้วย:
```sh
docker build --platform linux/amd64 -t seccourse-lab:amd64 .
```

## starter files (ไม่ได้อยู่ใน repo)

ไฟล์ตัวอย่างของแต่ละ Activity เป็นของผู้เขียน โหลดจาก companion site แล้ววางใน `lab/starter-files/`
(`run-lab.sh` จะ mount โฟลเดอร์นี้เข้า `/opt/lab` ให้อัตโนมัติ):

| ไฟล์ | Activity | ใช้ทำอะไร |
|---|---|---|
| `simple_web_server.py` | 7 | เซิร์ฟเวอร์ที่ตั้งใจทำไม่ปลอดภัย ให้เอาไป harden |
| `exif-sample.jpg` | 9 | ดึง GPS จาก EXIF |
| `disk.img` (FAT32) | 9 | กู้ไฟล์ที่ถูกลบ |
| `victim-2020` (ELF x86-64) | 11 | challenge binary มี `shell()` ให้ยิงเข้าไป |

โหลดได้ที่: https://www.cp.eng.chula.ac.th/~krerk/books/ComputerSecurity/files/

## Activity ไหนทำที่ไหน

| Activity | เรื่อง | ที่ทำ |
|---|---|---|
| 2 | Passwords / bcrypt / dictionary | container |
| 6, 6b | Crypto, PKI (openssl) | container |
| 7 | Hardening web server | container (port 8080) |
| 9 | Forensics: EXIF + กู้ไฟล์ | container |
| 11 | Buffer overflow | container (ต้องปิด ASLR ก่อน — ดูล่าง) |
| 13 | Physical security | ส่วนมากเชิงแนวคิด |
| 8 | Nmap scan | สแกนได้ แต่ **เป้าหมายต้องเป็นเครื่องที่ได้รับอนุญาตเท่านั้น** — ใบงานไม่แถมเป้าหมาย ต้องตั้งเอง (เช่น VM ตัวที่สองใน host-only network) |

## Activity 11: ปิด ASLR ก่อน

Container ปิด ASLR เองไม่ได้ (`/proc/sys/kernel/randomize_va_space` เป็นของ host, read-only ใน container) บน Docker Desktop "host" คือ Linux VM ของ Docker จึงปิดที่ VM นั้น:

```sh
./run-lab.sh --aslr      # ปิด ASLR ใน Docker VM (จนกว่าจะรีสตาร์ท Docker)
./run-lab.sh             # แล้วเข้า container ทำ Activity 11
```

ในใบงานคอมไพล์แบบปิด protection: `gcc -fno-stack-protector -no-pie -o ex2 ex2.c`

## ⚠️ ใช้อย่างถูกกฎหมาย

เทคนิคใน lab เป็นการโจมตีจริงเพื่อการศึกษาเชิงป้องกัน ทำได้เฉพาะเครื่อง/เป้าหมายที่เราเป็นเจ้าของหรือได้รับอนุญาตเป็นลายลักษณ์อักษร โดยเฉพาะ Activity 8 (nmap) — การสแกนเครื่องที่ไม่ได้รับอนุญาตผิดกฎหมาย (พ.ร.บ.คอมพิวเตอร์) ไม่ว่าผลจะเป็นอย่างไร ใน lab ให้สแกนเฉพาะ container/VM ของตัวเอง

## ทางเลือกถ้า emulation ช้าเกินไป

1. **Vagrant + VirtualBox** (`Vagrantfile` เตรียมไว้) — VM amd64 เต็ม ได้ networking จริงสำหรับ Activity 8/13 ด้วย: `brew install --cask virtualbox vagrant` แล้ว `vagrant up`
2. **Windows + WSL2** — ตามที่ใบงาน Activity 11 แนะนำ (`wsl --install -d Ubuntu`) ได้ x86-64 native เร็วสุดสำหรับ buffer overflow
