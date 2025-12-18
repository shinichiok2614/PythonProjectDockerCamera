import cv2

RTSP_URL = "rtsp://host.docker.internal:8554/cam"

cap = cv2.VideoCapture(RTSP_URL, cv2.CAP_FFMPEG)

if not cap.isOpened():
    print("❌ Không mở được RTSP stream")
    exit(1)

print("✅ Đã kết nối RTSP")

while True:
    ret, frame = cap.read()
    if not ret:
        print("⚠️ Mất frame")
        break

    cv2.imshow("Docker OpenCV RTSP", frame)

    if cv2.waitKey(1) & 0xFF == 27:
        break

cap.release()
cv2.destroyAllWindows()
