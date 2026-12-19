# codyssey-b2-1

나만의 용돈 기입장. 수입과 지출을 파일에 저장하고 조회, 검색, 월별 요약, 예산 경고, CSV 가져오기와 내보내기를 제공하는 콘솔 프로그램입니다.

## 실행 방법

Python 3.10 이상이 필요합니다. 표준 라이브러리만 쓰므로 설치할 것은 없습니다. 프로젝트 폴더에서 실행합니다.

```bash
python3 --version
```

```bash
python3 -m budget_app --help
```

```bash
python3 -m budget_app search --help
```

저장 폴더를 바꾸려면 명령 앞에 `--data-dir`을 씁니다.

```bash
python3 -m budget_app --data-dir ./my-data list
```

테스트는 다음 명령으로 실행합니다.

```bash
python3 -m unittest discover -s tests -v
```

## 저장 파일

기본 저장 폴더는 `./data`이며, 명령을 실행할 때 폴더와 파일이 없으면 자동으로 만듭니다. 데이터 파일의 형식은 JSONL(한 줄에 JSON 객체 하나)입니다.

| 파일 | 내용 | 한 줄의 예 |
|---|---|---|
| `transactions.jsonl` | 거래 | `{"id": "TX-000001", "type": "expense", "date": "2024-01-15", "amount": 15000, "category": "food", "memo": "점심", "tags": ["meal"]}` |
| `categories.jsonl` | 카테고리 | `{"name": "food"}` |
| `budgets.jsonl` | 월별 예산 | `{"month": "2024-01", "amount": 500000}` |
| `app.log` | 실행 기록(일반 텍스트). 시각, 명령, 결과, 실행 시간만 남깁니다 | `2024-01-15 12:30:00 list 성공 0.012초` |

## 주요 명령

아래 명령은 위에서부터 순서대로 실행할 수 있습니다. 대화형 명령은 질문에 값을 입력합니다.

거래 추가 (대화형)

```bash
python3 -m budget_app add
```

최신순 목록

```bash
python3 -m budget_app list --limit 5
```

조건 검색 (모든 옵션은 선택)

```bash
python3 -m budget_app search --from 2024-01-01 --to 2024-01-31 --category food --type expense --q 점심 --tag meal --limit 10
```

월 예산 저장과 월별 요약

```bash
python3 -m budget_app budget set --month 2024-01 --amount 500000
```

```bash
python3 -m budget_app summary --month 2024-01 --top 3
```

카테고리 관리 (add와 remove는 대화형)

```bash
python3 -m budget_app category list
```

```bash
python3 -m budget_app category add
```

```bash
python3 -m budget_app category remove
```

거래 수정과 삭제

```bash
python3 -m budget_app update --id TX-000001 --amount 20000 --memo "저녁"
```

```bash
python3 -m budget_app delete --id TX-000001
```

CSV 가져오기와 내보내기

```bash
python3 -m budget_app import --from samples/import_ok.csv
```

```bash
python3 -m budget_app export --out export.csv --month 2024-01
```

```bash
python3 -m budget_app export --out export-period.csv --from 2024-01-01 --to 2024-01-31
```

`add`의 입력 흐름은 다음과 같습니다.

```text
$ python3 -m budget_app add
날짜(YYYY-MM-DD): 2024-01-15
타입(income/expense): expense
카테고리: food
금액(양수): 15000
메모(선택): 점심
태그(쉼표로 구분, 없으면 엔터): meal
[저장 완료] id=TX-000001
```

## 고정한 동작

- **옵션 표기:** `--`로 통일합니다.
- **입력 방식:** `add`, `category add`, `category remove`는 대화형이고, 나머지는 옵션 방식입니다.
- **`update`:** 옵션 방식으로 고정합니다. `--id`와 함께 `--date`, `--type`, `--category`, `--amount`, `--memo`, `--tags` 중 하나 이상을 줍니다. `--memo ""`와 `--tags ""`는 값을 비웁니다.
- **기본 카테고리:** 카테고리 파일이 비어 있으면 `food`, `transport`, `rent`, `etc`, `salary`를 자동으로 만듭니다.
- **카테고리 삭제:** 사용 중인 카테고리는 삭제할 수 없습니다. 거래를 다른 카테고리로 옮긴 뒤 삭제합니다.
- **`list`, `search`:** 날짜 내림차순, 같은 날짜는 id 내림차순으로 기본 20건을 보여 줍니다. `search`는 결과가 개수만큼 차면 안내 문구를 출력합니다. 출력 열은 `id | date | type | category | amount | memo | tags`입니다.
- **`export`:** `--month` 또는 `--from`과 `--to`가 필요합니다. 출력 파일이 이미 있으면 덮어쓰지 않고 오류를 냅니다.
- **`import`:** 깨진 행이 하나라도 있으면 아무것도 저장하지 않고, 문제 행의 줄 번호와 이유를 모두 출력합니다. 같은 파일을 두 번 가져오면 중복으로 등록됩니다.
- **오류와 종료 코드:** 오류는 `[오류]`와 `[힌트]`로 출력합니다. 정상은 0, 처리한 오류는 1, 잘못된 옵션은 2로 끝납니다.

## import/export CSV 스키마

UTF-8 인코딩이며 첫 줄은 헤더입니다. 엑셀에서 저장한 UTF-8 CSV의 BOM도 읽을 수 있습니다. 거래 id는 CSV에 없으며, 가져올 때 새로 부여합니다.

| 컬럼 | 필수 | 설명 |
|---|---|---|
| `date` | 예 | `YYYY-MM-DD` |
| `type` | 예 | `income` 또는 `expense` |
| `category` | 예 | 등록된 카테고리 |
| `amount` | 예 | 양의 정수 |
| `memo` | 아니요 | 문자열 |
| `tags` | 아니요 | 쉼표로 구분한 문자열 |

```csv
date,type,category,amount,memo,tags
2024-01-15,expense,food,15000,"점심, 김밥","meal,lunch"
2024-01-05,income,salary,3000000,1월 월급,
```

예제 파일은 `samples/`에 있습니다. `import_ok.csv`와 `import_2024-03.csv`는 정상 파일이고, `import_broken.csv`는 깨진 행이 섞인 파일입니다.

## 평가기준별 확인

| 구분 | 평가기준 | 확인 방법 |
|---|---|---|
| 항목 1 기능 동작 | [E01 명령 8개 동작](#e01-명령-8개-동작) | 실행 화면 |
| 항목 1 기능 동작 | [E02 재실행 후 데이터 유지](#e02-재실행-후-데이터-유지) | 실행 화면 |
| 항목 1 기능 동작 | [E03 카테고리 관리](#e03-카테고리-관리) | 실행 화면 |
| 항목 1 기능 동작 | [E04 예산 저장과 초과 경고](#e04-예산-저장과-초과-경고) | 실행 화면 |
| 항목 1 기능 동작 | [E05 CSV 스키마](#e05-csv-스키마) | 실행 화면 |
| 항목 1 기능 동작 | [E06 오류 메시지와 해결 힌트](#e06-오류-메시지와-해결-힌트) | 실행 화면 |
| 항목 1 기능 동작 | [E07 종료 코드](#e07-종료-코드) | 실행 화면 |
| 항목 2 구조 설계 | [E08 모듈 분리와 책임](#e08-모듈-분리와-책임) | 설명 |
| 항목 2 구조 설계 | [E09 클래스 책임 경계](#e09-클래스-책임-경계) | 설명 |
| 항목 3 구현 방식 | [E12 데코레이터 분리](#e12-데코레이터-분리) | 설명 |
| 항목 4 분석과 판단 | [E14 저장 포맷 선택](#e14-저장-포맷-선택) | 설명 |
| 항목 4 분석과 판단 | [E15 10만 건 병목과 개선](#e15-10만-건-병목과-개선) | 설명 |
| 항목 4 분석과 판단 | [E16 깨진 CSV 행 처리](#e16-깨진-csv-행-처리) | 설명 |

### 항목 1 기능 동작

#### E01 명령 8개 동작

> add/list/search/summary/export/import/update/delete가 요구사항대로 동작하는가?

add, list, search, summary, export, import, update, delete를 차례로 실행

##### 1. add

세 번 실행해 거래 3건 추가

```bash
python3 -m budget_app add
```

![add 실행 화면](vhs/screenshots/e01-1-add.png)

##### 2. list

```bash
python3 -m budget_app list
```

![list 실행 화면](vhs/screenshots/e01-2-list.png)

##### 3. search

```bash
python3 -m budget_app search --from 2024-02-01 --to 2024-02-15
```

```bash
python3 -m budget_app search --category food --type expense
```

```bash
python3 -m budget_app search --q 월급
```

```bash
python3 -m budget_app search --tag lunch
```

![search 실행 화면](vhs/screenshots/e01-3-search.png)

##### 4. summary

```bash
python3 -m budget_app summary --month 2024-02 --top 3
```

![summary 실행 화면](vhs/screenshots/e01-4-summary.png)

##### 5. export

```bash
python3 -m budget_app export --out export.csv --month 2024-02
```

```bash
cat export.csv
```

![export 실행 화면](vhs/screenshots/e01-5-export.png)

##### 6. import

```bash
cat samples/import_ok.csv
```

```bash
python3 -m budget_app import --from samples/import_ok.csv
```

![import 실행 화면](vhs/screenshots/e01-6-import.png)

##### 7. update

```bash
python3 -m budget_app update --id TX-000001 --amount 15000 --memo "저녁"
```

![update 실행 화면](vhs/screenshots/e01-7-update.png)

##### 8. delete

```bash
python3 -m budget_app delete --id TX-000002
```

![delete 실행 화면](vhs/screenshots/e01-8-delete.png)

#### E02 재실행 후 데이터 유지

> 프로그램 재실행 후에도 거래/카테고리/예산 데이터가 유지되는가? (저장 파일 3개 이상)

E01 데이터에 이어 거래, 카테고리, 예산을 저장한 뒤 다시 실행해 유지 확인

##### 1. 저장

카테고리 1개, 거래 1건, 2월 예산 저장

```bash
python3 -m budget_app category add
```

```bash
python3 -m budget_app add
```

```bash
python3 -m budget_app budget set --month 2024-02 --amount 500000
```

![저장 화면](vhs/screenshots/e02-1-save.png)

##### 2. 저장 파일

`data/`의 JSONL 저장 파일 3개 확인

```bash
ls data/
```

```bash
cat data/transactions.jsonl
```

![거래 저장 파일 화면](vhs/screenshots/e02-2-files.png)

```bash
cat data/categories.jsonl
```

```bash
cat data/budgets.jsonl
```

![카테고리와 예산 저장 파일 화면](vhs/screenshots/e02-3-files.png)

##### 3. 재실행

```bash
python3 -m budget_app list
```

```bash
python3 -m budget_app category list
```

```bash
python3 -m budget_app summary --month 2024-02 --top 3
```

![재실행 화면](vhs/screenshots/e02-4-rerun.png)

#### E03 카테고리 관리

> category add/list/remove가 정상 동작하는가? (삭제 시 사용 중인 카테고리 처리 포함)

E02 데이터에 이어 카테고리 추가, 목록, 삭제 확인. 사용 중인 카테고리는 삭제 차단

##### 1. add, list

```bash
python3 -m budget_app category list
```

```bash
python3 -m budget_app category add
```

```bash
python3 -m budget_app category list
```

![category add, list 실행 화면](vhs/screenshots/e03-1-add-list.png)

##### 2. remove

쓰지 않는 `cafe`는 삭제, 거래가 쓰고 있는 `hobby`는 차단

```bash
python3 -m budget_app category remove
```

```bash
python3 -m budget_app category remove
```

![category remove 실행 화면](vhs/screenshots/e03-2-remove.png)

##### 3. 거래를 옮긴 뒤 다시 삭제

```bash
python3 -m budget_app update --id TX-000008 --category etc
```

```bash
python3 -m budget_app category remove
```

```bash
python3 -m budget_app category list
```

```bash
python3 -m budget_app search --category etc
```

![거래를 옮긴 뒤 다시 삭제한 화면](vhs/screenshots/e03-3-move-remove.png)

#### E04 예산 저장과 초과 경고

> budget set이 저장되며, summary에서 예산 사용률/초과 여부가 출력되는가?

E03 데이터에 이어 1월 예산 저장, 사용률과 초과 경고 확인

##### 1. budget set

1월 예산 200000원 저장

```bash
python3 -m budget_app budget set --month 2024-01 --amount 200000
```

```bash
cat data/budgets.jsonl
```

![budget set 실행 화면](vhs/screenshots/e04-1-set.png)

##### 2. 사용률

지출 185000원, 예산 안이라 사용률만 출력

```bash
python3 -m budget_app summary --month 2024-01 --top 3
```

![summary 사용률 화면](vhs/screenshots/e04-2-usage.png)

##### 3. 초과

예산을 150000원으로 바꿔 저장, 초과 경고 출력

```bash
python3 -m budget_app budget set --month 2024-01 --amount 150000
```

```bash
cat data/budgets.jsonl
```

```bash
python3 -m budget_app summary --month 2024-01 --top 3
```

![summary 초과 경고 화면](vhs/screenshots/e04-3-over.png)

#### E05 CSV 스키마

> import/export가 명시된 CSV 스키마(UTF-8, 헤더, 컬럼)로 동작하는가?

E04 데이터에 이어 1월 거래 내보내기, 3월 예제 CSV 가져오기 확인

##### 1. export

헤더 `date,type,category,amount,memo,tags`와 UTF-8 인코딩 확인

```bash
python3 -m budget_app export --out export-2024-01.csv --month 2024-01
```

```bash
cat export-2024-01.csv
```

```bash
file --mime-encoding export-2024-01.csv
```

![export 실행 화면](vhs/screenshots/e05-1-export.png)

##### 2. import

같은 스키마의 3월 예제 CSV 3건 가져오기

```bash
file --mime-encoding samples/import_2024-03.csv
```

```bash
cat samples/import_2024-03.csv
```

```bash
python3 -m budget_app import --from samples/import_2024-03.csv
```

![import 실행 화면](vhs/screenshots/e05-2-import.png)

##### 3. 확인

따옴표 안 쉼표가 든 메모와 태그 여러 개가 그대로 저장됨

```bash
python3 -m budget_app search --from 2024-03-01 --to 2024-03-31
```

![가져온 거래 확인 화면](vhs/screenshots/e05-3-check.png)

#### E06 오류 메시지와 해결 힌트

> 잘못된 입력/파일 오류에서 스택트레이스 없이 오류 메시지와 해결 힌트를 출력하는가?

E05 데이터에 이어 잘못된 입력, 파일 오류, 깨진 CSV 확인. 모두 `[오류]`와 `[힌트]`만 출력

##### 1. 잘못된 입력

없는 날짜, 잘못된 타입, 음수 금액, 없는 id

```bash
python3 -m budget_app search --from 2024-13-01
```

```bash
python3 -m budget_app search --type food
```

```bash
python3 -m budget_app budget set --month 2024-01 --amount -5
```

```bash
python3 -m budget_app update --id TX-999999 --amount 100
```

![잘못된 입력 오류 화면](vhs/screenshots/e06-1-input.png)

##### 2. 파일 오류

없는 파일 가져오기, 이미 있는 파일로 내보내기

```bash
python3 -m budget_app import --from samples/nofile.csv
```

```bash
python3 -m budget_app export --out export.csv --month 2024-01
```

![파일 오류 화면](vhs/screenshots/e06-2-file.png)

##### 3. 깨진 CSV

깨진 행의 줄 번호와 이유를 모두 출력, 아무것도 저장하지 않음

```bash
cat samples/import_broken.csv
```

```bash
python3 -m budget_app import --from samples/import_broken.csv
```

![깨진 CSV 오류 화면](vhs/screenshots/e06-3-broken-csv.png)

#### E07 종료 코드

> 오류 상황에서 종료 코드가 0이 아님을 확인할 수 있는가?

E06에 이어 `echo $?`로 종료 코드 확인. 처리한 오류는 1, 잘못된 옵션은 2, 정상은 0

##### 1. 처리한 오류

```bash
python3 -m budget_app update --id TX-999999 --amount 100
```

```bash
echo $?
```

```bash
python3 -m budget_app import --from samples/import_broken.csv
```

```bash
echo $?
```

![종료 코드 1 화면](vhs/screenshots/e07-1-exit1.png)

##### 2. 잘못된 옵션과 정상

```bash
python3 -m budget_app list --limit abc
```

```bash
echo $?
```

```bash
python3 -m budget_app lsit
```

```bash
echo $?
```

```bash
python3 -m budget_app list --limit 1
```

```bash
echo $?
```

![종료 코드 2와 0 화면](vhs/screenshots/e07-2-exit2-0.png)

### 항목 2 구조 설계

#### E08 모듈 분리와 책임

> 코드가 3개 이상 모듈로 분리되어 있고, 각 모듈의 책임을 "어떻게" 나눴는지 설명할 수 있는가?

`budget_app` 패키지 안의 `.py` 파일 하나하나가 모듈. 고치는 이유가 다르면 다른 모듈로 분리

| 모듈 | 요약 | 책임 | 언제 고치나 |
|---|---|---|---|
| `cli.py` | 입출력 창구 | 명령과 옵션 해석, 입력 받기, 결과 출력 | 화면이나 명령이 바뀌면 |
| `services.py` | 업무 규칙 | 검색, 월별 요약, 예산 계산, 사용 중 카테고리 삭제 차단 | 규칙이 바뀌면 |
| `repository.py` | 파일 저장소 | JSONL 읽기와 쓰기, 안전한 파일 교체, CSV 읽기와 쓰기 | 저장 방식이 바뀌면 |
| `models.py` | 데이터 모양 | 거래(`Transaction`) 모양 정의, 입력값 검사 | 거래 항목이나 입력 형식이 바뀌면 |
| `decorators.py` | 공통 기능 | 모든 명령의 오류 처리, 실행 로그, 실행 시간 측정 ([E12](#e12-데코레이터-분리)) | 공통 처리가 바뀌면 |
| `errors.py` | 공통 오류 | 오류 메시지와 해결 힌트를 담는 오류 클래스 | 오류에 담을 정보가 바뀌면 |
| `__main__.py` | 시작 버튼 | `python3 -m budget_app`의 시작점 | 거의 없음 |
| `__init__.py` | 패키지 표시 | 폴더를 패키지로 표시 | 거의 없음 |

#### E09 클래스 책임 경계

> 최소 2개 이상의 클래스에 부여한 책임 경계를 "어떻게" 정했는지 설명할 수 있는가?

판단하는 클래스와 읽고 쓰는 클래스로 분리. 예시는 `BudgetService`와 `CategoryStore`

| 클래스 | 파일 | 역할 |
|---|---|---|
| `BudgetService` | `services.py` | 매니저 (판단) |
| `CategoryStore` | `repository.py` | 창고 담당 (읽고 쓰기) |

### 항목 3 구현 방식

#### E12 데코레이터 분리

> 데코레이터로 분리한 공통 기능이 무엇이며, "왜" 분리가 필요했는지 설명할 수 있는가?

모든 명령에 필요한 기능 3가지를 `decorators.py`로 분리

| 데코레이터 | 하는 일 |
|---|---|
| `handle_errors` | 오류를 `[오류]`와 `[힌트]`로 출력하고 종료 코드 1 반환 |
| `log_execution` | 시각, 명령, 성공 또는 실패, 실행 시간을 `app.log`에 기록 |
| `measure_time` | 명령의 실행 시간 측정 |

모든 명령 함수에 같은 순서로 적용

```python
@handle_errors
@log_execution
@measure_time
def cmd_list(args: argparse.Namespace) -> int:
```

- 분리한 이유: 명령마다 같은 코드를 반복하지 않고, 바꿀 때 한 곳만 고치며, 명령 함수에는 그 명령이 할 일만 남음
- 순서의 이유: 가장 안쪽에서 시간을 재고, 그 값을 로그에 남긴 뒤, 가장 바깥에서 오류를 출력. 실패한 명령도 시간과 로그가 남음
- 주의: `add` 같은 대화형 명령의 시간에는 입력을 기다린 시간도 포함

### 항목 4 분석과 판단

#### E14 저장 포맷 선택

> JSONL과 CSV 중 선택한 저장 포맷의 장단점을 비교하고, "왜" 그 포맷을 택했는지 근거를 말할 수 있는가?

저장은 JSONL, 다른 프로그램과 주고받기는 CSV

| 비교 | JSONL | CSV |
|---|---|---|
| 태그 목록 | `["meal", "lunch"]` 그대로 저장 | 한 칸에 합쳐 쓰고 읽을 때 다시 나눔 |
| 값의 타입 | 숫자와 문자열이 구분됨 | 모두 문자열이라 변환 필요 |
| 파일 크기 | 줄마다 항목 이름이 반복되어 큼 | 헤더에 한 번만 써서 작음 |
| 엑셀로 열기 | 바로 열기 어려움 | 바로 열 수 있음 |

JSONL을 택한 이유

- 거래의 태그가 목록이라 구조를 그대로 저장할 수 있음
- 한 줄이 거래 한 건이라 저장할 때 끝에 한 줄만 덧붙이고, 읽을 때 한 줄씩 처리
- 손상된 줄이 있으면 몇 번째 줄인지 알려 줄 수 있음
- 엑셀로 열기 어려운 단점은 CSV `export`로 보완

#### E15 10만 건 병목과 개선

> 거래가 10만 건으로 늘어난다면, 현재 구조에서 병목이 어디이며 "어떻게" 개선할지 설명할 수 있는가?

실제 측정이 아니라 코드 구조를 근거로 한 예상. 가장 큰 병목은 한 건만 다뤄도 거래 파일 전체를 읽거나 다시 쓰는 것

| 명령 | 10만 건일 때 병목 | 개선 |
|---|---|---|
| `update`, `delete` | 한 건을 바꾸려고 거래를 찾은 뒤 파일 전체를 다시 씀. 가장 부담이 큼 | 월별로 파일을 나눠 해당 월만 다시 쓰기 |
| `add` | 새 id를 정하려고 매번 파일 전체를 읽음 | 마지막 id를 따로 저장 |
| `list`, `search`, `summary` | 조건에 맞는 거래가 적어도 끝까지 읽음 | 월별 파일로 필요한 월만 읽기 |
| `import` | CSV의 모든 행을 검증하며 메모리에 올림 | 검증한 행을 임시 파일에 써 두고, 모두 정상일 때만 반영 |

- 조회할 때 메모리 부담은 작음: 제너레이터로 한 건씩 읽고, `list`와 `search`는 최신 `--limit`건만 유지
- 개선 순서: 마지막 id 저장(가장 간단) → 월별 파일 분리 → 더 커지면 인덱스가 있는 SQLite로 전환
- 월별로 나누면 id만으로는 어느 파일인지 모르므로, id와 월을 연결하는 인덱스도 필요
- SQLite는 저장 방식을 JSONL이나 CSV로 정한 이번 과제의 범위 밖. 바꾸더라도 파일 처리를 모아 둔 `repository.py`를 중심으로 수정

#### E16 깨진 CSV 행 처리

> import CSV에 일부 깨진 행이 섞이면, "어떻게" 처리해 사용자 신뢰를 지킬지 (부분 성공/롤백/리포트) 설명할 수 있는가?

부분 성공 대신 전부 취소하고, 문제 행을 모두 알려 주는 방식

1. 저장하기 전에 모든 행을 먼저 검증
2. 깨진 행이 하나라도 있으면 아무것도 저장하지 않음
3. 깨진 행의 줄 번호와 이유를 한 번에 모두 출력
4. 모두 정상이면 임시 파일에 쓴 뒤 교체. 저장 중 실패해도 원본 유지

| 방식 | 장점 | 단점 |
|---|---|---|
| 부분 성공 | 정상 행은 바로 저장 | 고친 파일을 다시 가져오면 이미 저장된 행이 중복됨 |
| 전부 취소 (선택) | 파일을 고쳐 그대로 다시 가져오면 됨 | 한 행만 깨져도 전체가 미뤄짐 |

- 전부 취소를 택한 이유: 어디까지 저장됐는지 사용자가 따로 확인할 필요가 없음
- 한계: 정상 파일을 두 번 가져오면 중복으로 등록됨
- 실행 화면은 [E06 오류 메시지와 해결 힌트](#e06-오류-메시지와-해결-힌트)의 깨진 CSV 참고
