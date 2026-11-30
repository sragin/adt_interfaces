# ADT 차량 상태 요약. status_publisher 가 10Hz 로 발행한다.
# 웹 상태 모니터(rosbridge)와 제노 텔레메트리(zenoh_adt)가 구독하는 단일 진입점이다.
# 값의 의미는 ADT_CAN_프로토콜_v3.1 을 따른다.

std_msgs/Header header

# navigator 유한상태머신 상태: idle / e_stop / manual / remote / auto
string state

# AVC 로 실제 송신한 응답(0x220 / 0x221)
AvcResponse avc_response

# AVC 로부터 수신한 지령(0x200 Auto_Command / 0x201 Auto_Drive / 0x202 Auto_Work)
AvcControl avc_cmd

# 하위 제어기로 내려가는 현재 지령
DriveControl drive_cmd
DumpControl dump_cmd

# 하위 제어기 피드백
DanfossFB danfoss
TreezeStatus treeze

# navigator 의 E-Stop 판정 근거(지금 성립 중인 조건 / 마지막 진입 원인)
EstopReason estop

# 차량 CAN 계기 데이터(냉각수/작동유 온도, 연료/요소수 잔량). 255 는 무효
VehicleGauge gauge

# 정밀 차속(km/h, + 전진 / - 후진). 변속기 ETC1 출력축 회전수 × 환산상수, 부호는 ETC2 현재 기어.
# 분해능 약 0.016 km/h, 100 Hz 원천. AVC 로 보내는 정수 차속(avc_response.vehicle_speed)과 별개.
# 수신 이력이 없으면 0 이고 age_speed_precise 가 -1 이다.
float32 vehicle_speed_precise

# 리모콘 스위치 / 무선 비상정지
bool remote_power_on      # 송신기 전원(PowerON). 꺼짐/슬립이면 false
bool remote_connected     # 송신기↔수신기 링크(S26). 수신기는 송신기가 꺼져도 프레임을 보낸다
bool remote_estop_sw
bool remote_mode_run_sw
bool remote_mode_manual_sw
bool remote_parking_on_sw
bool remote_parking_off_sw
bool estop_wireless

# 각 소스의 마지막 수신 후 경과 시간(초). 음수(-1)는 수신 이력 없음.
float32 age_state
float32 age_avc_response
float32 age_avc_cmd
float32 age_drive_cmd
float32 age_dump_cmd
float32 age_danfoss
float32 age_treeze
float32 age_remote
float32 age_estop_wireless
float32 age_estop
float32 age_gauge
float32 age_speed_precise
# AVC Auto_Command(0x200) CAN 프레임 마지막 수신. age_avc_cmd 는 can_parser 가 수신과 무관하게
# 주기 발행하는 avc_msg 토픽 기준이라 CAN1 이 끊겨도 갱신된다(2026-11-30 실차) — 통신 판단은 이것으로
float32 age_avc_can
