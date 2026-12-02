# B2-1 E03 시연 녹화: category add/list/remove, 사용 중인 카테고리 삭제 처리
# 순서: add/list -> remove(미사용은 삭제, 사용 중은 차단) -> 거래를 옮긴 뒤 다시 삭제
# vhs/ 에서 `vhs e03.tape` 로 실행한다.
# E02 바로 뒤에 이어서 찍는다. hobby 카테고리를 TX-000008 이 쓰고 있는 상태에서 시작한다.

Output e03.mp4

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

# 1/3 add, list
Type "# 1/3 category add, list" Enter
Sleep 500ms
Type "python3 -m budget_app category list" Enter
Wait
Sleep 2s
Type "python3 -m budget_app category add" Enter
Wait /카테고리명/
Type "cafe" Sleep 300ms Enter
Wait
Sleep 2s
Type "python3 -m budget_app category list" Enter
Wait
Sleep 4s

Hide
Type "clear" Enter
Wait
Show

# 2/3 remove
Type "# 2/3 category remove: 쓰지 않는 카테고리는 삭제, 사용 중이면 차단" Enter
Sleep 500ms
Type "python3 -m budget_app category remove" Enter
Wait /카테고리명/
Type "cafe" Sleep 300ms Enter
Wait
Sleep 2s
Type "python3 -m budget_app category remove" Enter
Wait /카테고리명/
Type "hobby" Sleep 300ms Enter
Wait
Sleep 5s

Hide
Type "clear" Enter
Wait
Show

# 3/3 사용 중인 카테고리 처리
Type "# 3/3 힌트대로 거래를 다른 카테고리로 옮긴 뒤 다시 삭제" Enter
Sleep 500ms
Type "python3 -m budget_app update --id TX-000008 --category etc" Enter
Wait
Sleep 2s
Type "python3 -m budget_app category remove" Enter
Wait /카테고리명/
Type "hobby" Sleep 300ms Enter
Wait
Sleep 2s
Type "python3 -m budget_app category list" Enter
Wait
Sleep 2s
Type "python3 -m budget_app search --category etc" Enter
Wait
Sleep 5s
