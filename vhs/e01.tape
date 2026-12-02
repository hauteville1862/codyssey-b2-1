# B2-1 E01 시연 녹화
# 순서: add(3건) -> list -> search -> summary -> export -> import -> update -> delete
# vhs/ 에서 `vhs e01.tape` 로 실행한다.
# 시작 전 codyssey-b2-1-demo/ 에 data/ 와 export.csv 가 없어야 한다.

Output e01.mp4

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

# 1/8 add: 거래 3건
Type "# 1/8 add: 대화형으로 거래 3건 추가" Enter
Sleep 500ms

Type "python3 -m budget_app add" Enter
Wait /날짜/
Type "2024-02-03" Sleep 300ms Enter
Wait /타입/
Type "expense" Sleep 300ms Enter
Wait /카테고리/
Type "food" Sleep 300ms Enter
Wait /금액/
Type "12000" Sleep 300ms Enter
Wait /메모/
Type "점심" Sleep 300ms Enter
Wait /태그/
Type "lunch" Sleep 300ms Enter
Wait
Sleep 2s

Type "python3 -m budget_app add" Enter
Wait /날짜/
Type "2024-02-10" Sleep 300ms Enter
Wait /타입/
Type "expense" Sleep 300ms Enter
Wait /카테고리/
Type "transport" Sleep 300ms Enter
Wait /금액/
Type "1500" Sleep 300ms Enter
Wait /메모/
Type "버스" Sleep 300ms Enter
Wait /태그/
Sleep 300ms Enter
Wait
Sleep 2s

Type "python3 -m budget_app add" Enter
Wait /날짜/
Type "2024-02-25" Sleep 300ms Enter
Wait /타입/
Type "income" Sleep 300ms Enter
Wait /카테고리/
Type "salary" Sleep 300ms Enter
Wait /금액/
Type "3000000" Sleep 300ms Enter
Wait /메모/
Type "2월 월급" Sleep 300ms Enter
Wait /태그/
Sleep 300ms Enter
Wait
Sleep 3s

Hide
Type "clear" Enter
Wait
Show

# 2/8 list
Type "# 2/8 list: 최신순 목록" Enter
Sleep 500ms
Type "python3 -m budget_app list" Enter
Wait
Sleep 4s

Hide
Type "clear" Enter
Wait
Show

# 3/8 search
Type "# 3/8 search: 기간, 카테고리, 타입, 메모, 태그로 검색" Enter
Sleep 500ms
Type "python3 -m budget_app search --from 2024-02-01 --to 2024-02-15" Enter
Wait
Sleep 2s
Type "python3 -m budget_app search --category food --type expense" Enter
Wait
Sleep 2s
Type "python3 -m budget_app search --q 월급" Enter
Wait
Sleep 2s
Type "python3 -m budget_app search --tag lunch" Enter
Wait
Sleep 4s

Hide
Type "clear" Enter
Wait
Show

# 4/8 summary
Type "# 4/8 summary: 월별 요약과 지출 TOP N" Enter
Sleep 500ms
Type "python3 -m budget_app summary --month 2024-02 --top 3" Enter
Wait
Sleep 4s

Hide
Type "clear" Enter
Wait
Show

# 5/8 export
Type "# 5/8 export: 조건에 맞는 거래를 CSV로 저장" Enter
Sleep 500ms
Type "python3 -m budget_app export --out export.csv --month 2024-02" Enter
Wait
Sleep 2s
Type "cat export.csv" Enter
Wait
Sleep 4s

Hide
Type "clear" Enter
Wait
Show

# 6/8 import
Type "# 6/8 import: CSV에서 거래 4건 가져오기" Enter
Sleep 500ms
Type "cat samples/import_ok.csv" Enter
Wait
Sleep 2s
Type "python3 -m budget_app import --from samples/import_ok.csv" Enter
Wait
Sleep 3s

Hide
Type "clear" Enter
Wait
Show

# 7/8 update
Type "# 7/8 update: 금액과 메모 수정" Enter
Sleep 500ms
Type 'python3 -m budget_app update --id TX-000001 --amount 15000 --memo "저녁"' Enter
Wait
Sleep 3s

Hide
Type "clear" Enter
Wait
Show

# 8/8 delete
Type "# 8/8 delete: 거래 삭제" Enter
Sleep 500ms
Type "python3 -m budget_app delete --id TX-000002" Enter
Wait
Sleep 5s
