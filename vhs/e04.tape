# B2-1 E04 시연 녹화: budget set 저장, summary 예산 사용률/초과 여부
# 순서: budget set 저장 확인 -> 예산 안 사용률 -> 예산을 줄여 초과 경고
# vhs/ 에서 `vhs e04.tape` 로 실행한다.
# E03 바로 뒤에 이어서 찍는다. 2024-01 지출 185000원, 2024-01 예산 없음 상태에서 시작한다.

Output e04.mp4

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

# 1/3 budget set
Type "# 1/3 budget set: 1월 예산 저장" Enter
Sleep 500ms
Type "python3 -m budget_app budget set --month 2024-01 --amount 200000" Enter
Wait
Sleep 2s
Type "cat data/budgets.jsonl" Enter
Wait
Sleep 4s

Hide
Type "clear" Enter
Wait
Show

# 2/3 사용률
Type "# 2/3 summary: 예산 안이면 사용률만 출력" Enter
Sleep 500ms
Type "python3 -m budget_app summary --month 2024-01 --top 3" Enter
Wait
Sleep 4s

Hide
Type "clear" Enter
Wait
Show

# 3/3 초과
Type "# 3/3 예산을 줄여 다시 저장하면 초과 경고 출력" Enter
Sleep 500ms
Type "python3 -m budget_app budget set --month 2024-01 --amount 150000" Enter
Wait
Sleep 2s
Type "cat data/budgets.jsonl" Enter
Wait
Sleep 2s
Type "python3 -m budget_app summary --month 2024-01 --top 3" Enter
Wait
Sleep 5s
