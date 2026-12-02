# B2-1 E07 시연 녹화: 오류 상황에서 종료 코드가 0이 아님을 확인
# 순서: 처리한 오류는 1 -> 잘못된 옵션은 2, 정상은 0
# vhs/ 에서 `vhs e07.tape` 로 실행한다.
# E06 바로 뒤에 이어서 찍는다. 데이터를 바꾸는 명령은 없다.

Output e07.mp4

Require python3

Set Shell "bash"
Set FontSize 20
Set FontFamily "D2Coding"
Set Width 1280
Set Height 720
Set Padding 30
Set TypingSpeed 80ms

Hide
Type "cd codyssey-b2-1-demo && clear" Enter
Wait
Show

# 1/2 처리한 오류
Type "# 1/2 처리한 오류: 종료 코드 1 (echo $? 로 확인)" Enter
Sleep 500ms
Type "python3 -m budget_app update --id TX-999999 --amount 100" Enter
Wait
Type "echo $?" Enter
Wait
Sleep 2s
Type "python3 -m budget_app import --from samples/import_broken.csv" Enter
Wait
Type "echo $?" Enter
Wait
Sleep 5s

Hide
Type "clear" Enter
Wait
Show

# 2/2 잘못된 옵션과 정상
Type "# 2/2 잘못된 옵션은 종료 코드 2, 정상은 0" Enter
Sleep 500ms
Type "python3 -m budget_app list --limit abc" Enter
Wait
Type "echo $?" Enter
Wait
Sleep 2s
Type "python3 -m budget_app lsit" Enter
Wait
Type "echo $?" Enter
Wait
Sleep 2s
Type "python3 -m budget_app list --limit 1" Enter
Wait
Type "echo $?" Enter
Wait
Sleep 5s
