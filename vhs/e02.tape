# B2-1 E02 시연 녹화: 재실행 후에도 거래/카테고리/예산 데이터가 유지되는가
# 순서: 저장(category add, add, budget set) -> 저장 파일 확인 -> 재실행해서 다시 읽기
# vhs/ 에서 `vhs e02.tape` 로 실행한다.
# 실제 시연처럼 E01 바로 뒤에 이어서 찍는다. data/ 를 지우지 않고
# e01.tape 가 끝난 상태(거래 6건, 기본 카테고리 5개, 예산 없음)에서 시작한다.

Output e02.mp4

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

# 1/3 저장
Type "# 1/3 저장: 카테고리, 거래, 예산을 하나씩 저장" Enter
Sleep 500ms

Type "python3 -m budget_app category add" Enter
Wait /카테고리명/
Type "hobby" Sleep 300ms Enter
Wait
Sleep 2s

Type "python3 -m budget_app add" Enter
Wait /날짜/
Type "2024-02-03" Sleep 300ms Enter
Wait /타입/
Type "expense" Sleep 300ms Enter
Wait /카테고리/
Type "hobby" Sleep 300ms Enter
Wait /금액/
Type "30000" Sleep 300ms Enter
Wait /메모/
Type "보드게임" Sleep 300ms Enter
Wait /태그/
Sleep 300ms Enter
Wait
Sleep 2s

Type "python3 -m budget_app budget set --month 2024-02 --amount 500000" Enter
Wait
Sleep 3s

Hide
Type "clear" Enter
Wait
Show

# 2/3 저장 파일 확인
Type "# 2/3 저장 파일: data/ 안의 JSONL 파일 3개와 실행 기록" Enter
Sleep 500ms
Type "ls data/" Enter
Wait
Sleep 2s
Type "cat data/transactions.jsonl" Enter
Wait
Sleep 4s

Hide
Type "clear" Enter
Wait
Show

Type "cat data/categories.jsonl" Enter
Wait
Sleep 2s
Type "cat data/budgets.jsonl" Enter
Wait
Sleep 4s

Hide
Type "clear" Enter
Wait
Show

# 3/3 재실행
Type "# 3/3 재실행: 명령마다 새 프로그램이 파일에서 다시 읽는다" Enter
Sleep 500ms
Type "python3 -m budget_app list" Enter
Wait
Sleep 2s
Type "python3 -m budget_app category list" Enter
Wait
Sleep 2s
Type "python3 -m budget_app summary --month 2024-02 --top 3" Enter
Wait
Sleep 5s
