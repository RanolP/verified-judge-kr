# 독립 검토 2차: dui44(e9bf842d), farm69(ee85f976)

비교 기준은 병합 커밋 `38cd0e24bfa55e03f8ed4a0b835ee15bbb2013d8`이다. 규칙·대장·Lean은 고치지 않았다.

## 1. dui44 `citesArt41`

96도1848, 92도2901, 97도1841의 `## 판례내용` 문장을 대장(`s` 문장)으로 모두 읽었다. 하급심 판결문은 열지 않았다.

| 쟁점 | 본문의 제41조 문장 | 사건 시점 문장 | 판정 |
|---|---|---|---|
| 96도1848-1 | 있음. s13(`judgment`), s22(`doctrine`) | 없음 | **틀림**: s13을 출처로 쓸 수 있다 |
| 92도2901-1 | 있음. s18(`doctrine`)뿐 | 없음 | 맞음: 지금 대장 규칙으로는 참조조문을 대신할 문장이 없다 |
| 97도1841-1 | 없음 | 없음 | 맞음 |
| 97도1841-2 | 없음 | 없음 | 맞음 |

- 96도1848 s13: "…피고인이 위 장소에서 술에 취한 채 운전하였다고 하여도 이는 도로교통법 제41조 제1항의 규정을 위반하여 운전한 것으로 볼 수 없다고 판시한 것은 정당하고…". 원심 판시를 옳다고 한 이 법원의 판단이다. 같은 문장이 이미 f3·a1의 출처다.
- 92도2901 s18: "도로교통법 제41조 제1항이 술에 취한 상태에서의 자동차의 운전을 금지하는 것은 … 목적이 있는 것인데". 일반 법리라 `docs/ledger_guide.md`상 findings 출처가 될 수 없다. 분류를 바꿔 쓰는 것은 권하지 않는다.
- 97도1841: 본문에는 "도로교통법 제2조 제1호"와 "도로교통법상의 음주측정거부죄"만 있다. 원심 사건번호 96노2538과 선고일은 행위일 문장이 아니다.
- `docs/independent_review_dui44_farm69.md`의 "본문의 제41조 언급은 96도1848 s22, 92도2901 s18에 있으나 법리 분류"는 s13을 빠뜨렸다.

### 참조조문을 출처로 받는가

어긋나지 않는다.

- `docs/ledger_guide.md`는 findings 출처로 `meta`를 허용하고, `scripts/ledger/build.py`도 받는다.
- `scripts/ledger/common.py`는 `## 참조조문` 줄만 `m1, m2, …`(class `meta`, "편집자가 붙인 것")로 만든다.
- 대장 전체에서 `meta`가 출처인 findings는 28개 영역 1321개다.

다만 눈에 띈 다른 영역의 예는 주로 "구 …(… 개정되기 전의 것)" 같은 판본 표기나 적용 조문이다. 여기서는 "구" 표기 없는 조문 번호에서 구법임을 끌어낸다. 1321개를 유형별로 확인하지는 않았다.

### 결론을 숨겨 들여오는가

숨기지 않는다(맞음).

- `citesArt41 = true`여도 도로 위 운전이면 `DrunkDriving`이 증명된다(`onRoad_guilty`).
- 행위일·구법 표기가 없으면 이 필드는 `OffRoadIncluded`만 거짓으로 만든다(`art41_only_offroad`). 무죄에는 장소가 도로가 아니라는 사실이 따로 필요하다.
- 이 전제를 빼면 반례가 있다. 벌칙 `.art148_2`, 행위일 모름(`unmarkedDate := 20150101`)인 세계에서 `DrunkDriving`(`x_drunk`, `y_96`)과 `Refusal`(`x_refusal`)이 증명된다. 네 쟁점의 findings는 `penalty`를 정하지 않으므로 이 전제가 실제로 결론을 받친다.

### 날짜와 어긋날 때

| 세계 | 서는 것 |
|---|---|
| 행위일 2015-01-01 + `citesArt41` | 날짜가 이긴다. 주차장에서도 `DrunkDriving`(`late_drunk`) |
| 구법 표기 16037 + `citesArt41` | 표기가 이긴다. `DrunkDriving`(`lateLaw_drunk`) |
| 날짜 없음 + `.art148_2`(2009~) + `citesArt41`(~2006) | 도로 밖은 `¬ DrunkDriving`(`clash_offroad`), `Since2011`도 참(`clash_since2011`), 도로 위는 `DrunkDriving`(`clash_road`) |

모순 입력을 거부하지 않는다. 네 사건의 findings에는 날짜·표기·벌칙이 모두 없어 결론에는 영향이 없다.

### 최소 diff (적용하지 않음)

```diff
--- docs/dui44/ledger/96도1848.json  (96도1848-1 findings f4)
-     "src": "m9",
+     "src": "s13",
--- VerifiedJudgeKr/Crim/DrunkDriving/Cases/C96Do1848.lean  (build.py가 다시 만든다)
-  /-- [m9] 원문: "도로교통법 제41조 제1항" -/
+  /-- [s13] 원문: "도로교통법 제41조 제1항" -/
```

`quote`와 `prop`은 그대로다. **내려갈 증명은 없다.** `s13`은 `judgment` 분류이고 인용구가 그 문장에 있음을 확인했다. `build.py` 재생성은 해 보지 않았다.

## 2. farm69 거리 요건

| 양도일 | 원문상 거리 요건 | 컴파일 결과 | 판정 |
|---|---|---|---|
| 1990-12-31 | 재촌 요건 자체가 없음 | 1000km도 `HomeOk`, `Pit5dDistance`는 거짓 | 맞음 |
| 1991-01-01 | 8km | 8km `HomeOk`, 9km `¬ HomeOk` | 맞음 |
| 1991-12-31 | 8km | 8km `HomeOk`, 9km `¬ HomeOk` | 맞음 |
| 1992-01-01 | 20km | 9·20km `HomeOk`, 21km `¬ HomeOk` | 맞음 |

컴파일은 `leaseDistance := fun _ => True`로 해서 판단 술어가 새어 들어오지 않는 것도 봤다. 판본 표기(`decreeBefore`)가 있는 입력은 이번에 보지 않았다.

원문(legalize-kr `kr/소득세법/시행령.md`):

- 제13194호(커밋 `5ea67047cec25c783d7707ac41305e4eec8010a7`)
  - 제14조 ⑧ 3.: "농지로부터 8킬로미터이내의 거리에 있는 지역"
  - 부칙 제1조: "이 영은 1991년 1월 1일부터 시행한다."
  - 부칙 제3조: "이 영중 양도소득세에 관한 개정규정은 이 영 시행후 최초로 양도하는 것부터 적용한다."
- 제13540호(커밋 `478ac9657b9c42b6fe27c22ff4f087398a5004c9`)
  - 제14조 ⑧ 3.: "농지로부터 20킬로미터이내의 거리에 있는 지역"
  - 부칙 제1조: "이 영은 1992년 1월 1일부터 시행한다."(단서는 다른 조)
  - 부칙 제5조 ①: "제14조제8항제3호ㆍ…의 개정규정은 이 영 시행후 최초로 양도하는 것부터 적용한다."

## 3. 명령과 출력

옛 시행령은 저장소 `data/statutes`에 `index.tsv`(sha256)만 있고 본문이 없다. 위 두 커밋의 파일을 `raw.githubusercontent.com`에서 임시 폴더로 받았다. 받은 파일의 제14조를 `scripts/statute_versions.py`의 `extract_body`·`sha256`으로 계산한 값은 `index.tsv`와 둘 다 일치한다(13194 `fdca0bb3…`, 13540 `a65eaace…`). 부칙은 이 해시의 대상이 아니다.

```text
$ lake build VerifiedJudgeKr.Crim.DrunkDriving.Cases.{C92Do2901,C96Do1848,C97Do1841}
Build completed successfully.            (약 11초)
$ lake build VerifiedJudgeKr.PIT.Farm.Rules
Build completed successfully.            (약 9초)

$ lake env lean farm.lean                 rc=0
'd1990' depends on axioms: [propext, Quot.sound]
'd1990_nodist' depends on axioms: [propext, Quot.sound]
'a8' depends on axioms: [propext, Quot.sound]
'b8' depends on axioms: [propext, Quot.sound]
'c20' depends on axioms: [propext, Quot.sound]

$ lake env lean dui.lean                  rc=0
'onRoad_guilty' depends on axioms: [propext, Quot.sound]
'x_drunk' depends on axioms: [propext, Quot.sound]
'x_refusal' depends on axioms: [propext]
'y_96' depends on axioms: [propext, Quot.sound]
'late_drunk' depends on axioms: [propext, Quot.sound]
'lateLaw_drunk' depends on axioms: [propext, Quot.sound]
'clash_offroad' depends on axioms: [propext]
'clash_road' depends on axioms: [propext, Quot.sound]
```

`dui.lean`의 첫 실행은 `simp`가 `max 20091002 20150101`을 계산하지 않아 실패했다(rc=1). `decide`로 증명한 보조정리를 더해 다시 돌렸다.

실험의 핵심 정의:

```lean
-- farm.lean
def w (d : Date) : World := { World.base with transferDate := some d, leaseDistance := fun _ => True }
-- dui.lean
def car : World := { World.base with vehicle := some .automobile, operation := some .drove, bac := some 310 }
def onRoad : World := { car with penalty := some .art107_2, place := some .road, citesArt41 := true }
def x : World := { car with penalty := some .art148_2, place := some .streetParking, unmarkedDate := 20150101,
                            response := some .refused, request := some .breathalyzer, suspicion := True }
def y : World := { x with place := some .premises }
def late : World := { x with actDate := some 20150101, citesArt41 := true }
def lateLaw : World := { x with lawBefore := some 16037, citesArt41 := true }
def clash : World := { x with citesArt41 := true }
```

## 4. 사람이 정할 것

- 92도2901·97도1841처럼 참조조문에만 기대 구법임을 정하는 전제를 받을지.
- 96도1848-1의 출처를 s13으로 바꿀지.
