# B2-1 E05 시연 녹화: import/export가 CSV 스키마(UTF-8, 헤더, 컬럼)로 동작하는가
# 순서: export 후 헤더·컬럼·인코딩 확인 -> 새 예제 CSV import -> 가져온 거래 확인
# vhs/ 에서 `vhs e05.tape` 로 실행한다.
# E04 바로 뒤에 이어서 찍는다. export-2024-01.csv 가 없고, 3월 거래가 없는 상태에서 시작한다.

Output e05.mp4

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

# 1/3 export
Type "# 1/3 export: 헤더와 컬럼, UTF-8 인코딩 확인" Enter
Sleep 500ms
Type "python3 -m budget_app export --out export-2024-01.csv --month 2024-01" Enter
Wait
Sleep 2s
Type "cat export-2024-01.csv" Enter
Wait
Sleep 2s
Type "file --mime-encoding export-2024-01.csv" Enter
Wait
Sleep 4s

Hide
Type "clear" Enter
Wait
Show

# 2/3 import
Type "# 2/3 import: 같은 스키마의 3월 예제 CSV 가져오기" Enter
Sleep 500ms
Type "file --mime-encoding samples/import_2024-03.csv" Enter
Wait
Sleep 2s
Type "cat samples/import_2024-03.csv" Enter
Wait
Sleep 2s
Type "python3 -m budget_app import --from samples/import_2024-03.csv" Enter
Wait
Sleep 4s

Hide
Type "clear" Enter
Wait
Show

# 3/3 확인
Type "# 3/3 가져온 거래 확인: 따옴표 안 쉼표와 태그 여러 개" Enter
Sleep 500ms
Type "python3 -m budget_app search --from 2024-03-01 --to 2024-03-31" Enter
Wait
Sleep 5s
