# B2-1 E06 시연 녹화: 잘못된 입력/파일 오류에서 스택트레이스 없이 오류 메시지와 해결 힌트 출력
# 순서: 잘못된 입력 -> 파일 오류 -> 깨진 행이 섞인 CSV
# vhs/ 에서 `vhs e06.tape` 로 실행한다.
# E05 바로 뒤에 이어서 찍는다. 모든 명령이 오류로 끝나므로 데이터는 바뀌지 않는다.

Output e06.mp4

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

# 1/3 잘못된 입력
Type "# 1/3 잘못된 입력: 날짜, 타입, 금액, 없는 id" Enter
Sleep 500ms
Type "python3 -m budget_app search --from 2024-13-01" Enter
Wait
Sleep 2s
Type "python3 -m budget_app search --type food" Enter
Wait
Sleep 2s
Type "python3 -m budget_app budget set --month 2024-01 --amount -5" Enter
Wait
Sleep 2s
Type "python3 -m budget_app update --id TX-999999 --amount 100" Enter
Wait
Sleep 5s

Hide
Type "clear" Enter
Wait
Show

# 2/3 파일 오류
Type "# 2/3 파일 오류: 없는 파일 가져오기, 이미 있는 파일로 내보내기" Enter
Sleep 500ms
Type "python3 -m budget_app import --from samples/nofile.csv" Enter
Wait
Sleep 2s
Type "python3 -m budget_app export --out export.csv --month 2024-01" Enter
Wait
Sleep 5s

Hide
Type "clear" Enter
Wait
Show

# 3/3 깨진 CSV
Type "# 3/3 깨진 행이 섞인 CSV: 줄 번호와 이유를 모두 출력하고 아무것도 저장하지 않음" Enter
Sleep 500ms
Type "cat samples/import_broken.csv" Enter
Wait
Sleep 2s
Type "python3 -m budget_app import --from samples/import_broken.csv" Enter
Wait
Sleep 6s
