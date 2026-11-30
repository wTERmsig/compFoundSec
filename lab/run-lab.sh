#!/usr/bin/env bash
# run-lab.sh -- เปิด lab container สำหรับ "Computer Security: The Foundations"
# เครื่องนี้: Apple Silicon (arm64) -> รัน image แบบ amd64 ด้วย emulation
#
# ใช้งาน:
#   ./run-lab.sh            # เข้า shell ใน container (ทำ Activity 2,6,6b,7,9,11,13)
#   ./run-lab.sh --aslr     # เตือน/ช่วยปิด ASLR ก่อน Activity 11 (ดูหมายเหตุด้านล่าง)
#
# starter-files/ ถูก mount เข้าไปที่ /opt/lab ใน container:
#   simple_web_server.py  (Activity 7)
#   exif-sample.jpg       (Activity 9 - EXIF)
#   disk.img              (Activity 9 - recover file, 4GB)
#   victim-2020           (Activity 11 challenge, x86-64)
#
# ไฟล์ที่สร้าง/แก้ใน /opt/lab จะอยู่คงที่ใน lab/starter-files/ บนเครื่อง
# (mount ไว้) ส่วนที่อื่นใน container จะหายเมื่อออก (--rm)

set -euo pipefail
cd "$(dirname "$0")"

IMAGE="seccourse-lab:amd64"

if ! docker image inspect "$IMAGE" >/dev/null 2>&1; then
  echo "ยังไม่มี image $IMAGE — build ก่อนด้วย:"
  echo "    docker build --platform linux/amd64 -t $IMAGE ."
  exit 1
fi

# Activity 11 ต้องปิด ASLR. container ปิดเองไม่ได้ (/proc/sys/.../randomize_va_space
# เป็นของ host และ read-only ใน container). บน Docker Desktop (Apple Silicon)
# host คือ Linux VM ของ Docker ไม่ใช่ macOS — ปิด ASLR ที่ VM นั้น:
if [[ "${1:-}" == "--aslr" ]]; then
  echo "ปิด ASLR ใน Docker Linux VM (มีผลจนกว่าจะรีสตาร์ท Docker)..."
  docker run --rm --platform linux/amd64 --privileged --pid=host alpine \
    nsenter -t 1 -m -u -n -i sh -c 'echo 0 > /proc/sys/kernel/randomize_va_space && echo "randomize_va_space=$(cat /proc/sys/kernel/randomize_va_space)"'
  echo "เสร็จ — ต่อด้วย ./run-lab.sh เพื่อเข้า container แล้วทำ Activity 11"
  exit 0
fi

echo "เข้า lab container (amd64 emulate). พิมพ์ exit เพื่อออก."
echo "starter files อยู่ที่ /opt/lab  |  wordlist: /opt/lab/wordlists/"
exec docker run --rm -it \
  --platform linux/amd64 \
  --cap-add=SYS_PTRACE --security-opt seccomp=unconfined \
  -v "$PWD/starter-files":/opt/lab \
  -p 8080:8080 -p 60000:60000 \
  "$IMAGE"
