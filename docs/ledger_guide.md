# 판결문 문장 대장과 판례 증명 작성 지침

이 문서는 판결문을 논리명제로 옮기는 작업자(에이전트)와 검토자가 따르는 규칙이다. 영역마다 같다.
영역별 어휘와 규칙은 `<영역 Lean 폴더>/Rules.lean`과 `docs/<영역>/rules.json`에 있다.

## 목표

판결문 문장을 하나하나 분류하고, 쟁점에 쓰이는 문장을 Lean 명제로 옮긴 뒤, 법원의 결론을
**인정사실 + 법령 규칙**에서 theorem으로 끌어낸다. 끌어낼 수 없으면 미증명으로 남기고 이유를 적는다.
재현 수치를 올리는 것은 목표가 아니다. 판결문에 없는 전제를 넣어 증명하는 것이 가장 나쁜 결과다.

## 절대 규칙

1. 전제(`findings`)로 둘 수 있는 것은 **법원이 인정한 사실**을 말하는 구절뿐이다.
   - 된다: 법원이 직접 인정한 사실, 원심이 인정했고 이 법원이 받아들인(또는 다투어지지 않은) 사실.
   - 안 된다: 당사자 주장("원고는 …라고 주장한다"), 과세관청이 본 내용("피고는 …로 보아"), 이 법원이 배척하거나
     파기한 원심 인정, 판시사항·판결요지(편집자 요약), 선고일·사건명에서 미루어 짐작한 것, 일반 상식.
   - 과세관청의 처분 내용 자체(언제 얼마를 부과했다)는 사실이지만, 처분의 전제가 된 과세관청의 평가는 사실이 아니다.
2. "해당한다", "부당하다", "시가보다 낮다", "특수관계자인" 같은 **법적·평가적 판단**은 `findings`에 넣지 않는다.
   원자 사실에서 규칙으로 끌어낼 수 있으면 끌어내고, 없으면 `assessments`(법원의 판단을 전제로 받음)에 넣는다.
   `assessments`도 판결문에 그 판단을 말하는 구절이 있어야 한다. 구절이 없으면 넣지 않는다.
   - 결론 문장 자체(증명하려는 것)를 `assessments`에 넣어 증명하면 순환이다. 금지.
     예: 목표가 `Denied w`인데 `assessments`에 `Denied w`를 넣는 것.
   - 가능한 한 낮은 단계의 술어로 받는다. 예: 법원이 "저가로 양도"라고만 했으면 `Below w`,
     "경제적 합리성이 없다"고 했으면 `¬ w.rational`.
3. 모든 명제에는 `src`(문장 번호)와 `quote`(그 문장의 글자 그대로인 부분 문자열)를 단다.
   `quote`는 그 명제를 뒷받침하는 가장 짧은 구절로 한다. 명제는 구절이 말하는 것보다 더 말하면 안 된다.
4. `sorry`, `axiom`, `native_decide`는 쓰지 않는다. `Rules.lean`, `rules.json`, `scripts/`는 고치지 않는다.
5. 전제가 모자라면 `status: "unproved"`로 두고 `unproved_kind`와 `unproved_reason`을 적는다.
   - `no_facts`: 판결문에 필요한 인정사실·판단 구절이 없다(어떤 요건의 구절이 없는지 적는다).
   - `vocab_gap`: 사실은 있으나 `World`의 어휘로 옮길 수 없다(어떤 사실인지 적는다).
   - `rule_gap`: 규칙이 이 쟁점의 법리를 담고 있지 않다.
   - `rule_conflict`: 인정사실에 규칙을 적용하면 법원과 반대 결론이 나온다.
   - `circular`: 다툰 판단을 그대로 전제로 받아야만 증명된다.
   - `court_undetermined`: 법원이 그 쟁점의 결론을 내지 않았다(심리 미진 파기환송 등).
   - 미증명이어도 옮길 수 있는 `findings`·`assessments`는 모두 옮긴다. 결론의 일부가 증명되면 `partial`에 적는다.
6. 숫자·날짜는 판결문 구절에 적힌 그대로 옮긴다. 계산해서 얻은 값은 계산의 재료가 모두 구절에 있을 때만 쓰고
   `note`에 계산을 적는다.

## 문장 분류 (`classes`)

`s`로 시작하는 모든 문장을 빠짐없이 하나의 분류에 넣는다. 범위는 `"s5-s9"`처럼 쓸 수 있다.

| 분류 | 뜻 |
|---|---|
| `fact` | 법원이 인정한 사실(이 법원이 받아들인 원심 인정사실 포함) |
| `lower` | 원심의 인정·판단을 소개하는 문장("원심은 … 판단하였다") |
| `law` | 법령 내용을 말하는 문장 |
| `doctrine` | 일반 법리를 말하는 문장 |
| `claim` | 당사자 주장·상고이유를 소개하는 문장 |
| `judgment` | 이 법원의 판단(사실에 법을 적용한 결론, 원심의 당부 판단) |
| `procedure` | 당사자 표시, 주문, 목차·제목, 법관 이름, 절차 |
| `other` | 그 밖 |

한 문장에 사실과 판단이 섞여 있으면 중심이 되는 쪽으로 분류한다. `findings`의 출처는 `fact`·`lower`·`judgment`·`meta`
분류 문장이어야 하고(`judgment` 문장 안의 사실 구절은 `quote`로 집는다), `claim`·`law`·`doctrine` 문장은 출처가 될 수 없다.
`lower` 문장을 출처로 쓸 때는 이 법원이 그 사실인정을 받아들였는지 확인한다.

## 쟁점과 결론

대장의 `issues`에는 쟁점 id와 예전 추출의 `old_expect`·`old_note`가 들어 있다. 이것은 **참고**일 뿐이다.
결론(`court_conclusion`)은 판결문에서 직접 확인하고 `conclusion`에 결론 문장의 `src`·`quote`를 적는다.
예전 값과 다르면 판결문을 따르고 `note`에 적는다. 쟁점을 더하거나 빼지 않는다.
한 판결에 쟁점이 여럿이면 쟁점마다 `findings`를 따로 적는다(같은 구절을 다시 써도 된다).

`goal`은 `rules.json`의 `goals[court_conclusion]`에 있는 것 가운데 하나다.

## 주석 파일과 만들기

주석 파일(JSON)을 자기 작업 폴더에 쓰고 아래를 실행한다. 형식은 `scripts/ledger/build.py` 머리말에 있다.

```sh
export PATH=/home/user/lean/lean-4.15.0-linux/bin:$PATH
cd /home/user/verified-judge-kr
python3 scripts/ledger/build.py <영역> <사건번호> <주석.json>     # 검사 + 대장 갱신 + Lean 파일 생성
lake env lean <lean_dir>/Cases/<모듈>.lean                        # 컴파일(출력이 없으면 통과)
```

- `lake build`는 실행하지 않는다(여러 작업자가 같은 폴더에서 일한다). `lake env lean <파일>`만 쓴다.
- 자기 묶음의 대장·Lean 파일만 건드린다. git 명령(add, commit, checkout 등)은 실행하지 않는다.
- 컴파일이 통과할 때까지 주석을 고쳐 다시 만든다. 증명이 끝내 안 되면 전제를 더하지 말고 미증명으로 바꾼다.
- 검토자는 대장(`docs/<영역>/ledger/<사건번호>.json`)의 `issues`를 직접 고친 뒤 주석 인자 없이 `build.py`를 실행한다.

## Lean 증명 요령

`holding`의 꼴은 생성기가 정한다: `theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : <goal>`.
`findings`가 없으면 `hf`가, `assessments`가 없으면 `ha`가 없다. `proof`에는 전술만 적는다.

- 정의 펼치기: `simp only [TypeMet, hf.f3]`, `simp [GapOk, ThresholdOff, decreeLacks, hf.f2]`.
- 존재·논리곱: `refine ⟨증인, ?_, ?_⟩`, 논리합: `Or.inl`/`Or.inr`, `left`/`right`.
- 목록 원소: `by simp [hf.f4]` (`f4 : w.tiesFromTaxpayer = [...]`일 때 `t ∈ w.tiesFromTaxpayer`).
- 수 비교: `by simp [hf.f6]`, `by omega`, `by decide`.
- 부정 결론(`¬ Denied w`): `intro ⟨hr, ht, hn⟩` 뒤 모순을 보이거나, `Rules.lean`의 `not_denied_of_*` 정리를 쓴다.
- 귀납 술어(`Market`, `MarketRate`)는 생성자로 만든다: `.comparable c ⟨…⟩`.

`model`은 `World.base`에서 바꿀 필드를 줄마다 적는다(`필드 := 값`). 모든 `findings`·`assessments`를 만족해야 한다.
기본 `consistent` 증명(`simp [model, World.base]`)이 안 되면 `consistent_proof`에 전술을 적는다.
모델을 만들 수 없으면(가정이 서로 모순이면) 옮긴 명제가 틀렸다는 뜻이다. 다시 본다.

## 예시 (cit52, 97누13184)

`docs/cit52/ledger/97누13184.json`과 `VerifiedJudgeKr/CIT52/Cases/C97Nu13184.lean`을 본다.
이 판결은 판례내용에 특수관계를 말하는 문장이 없어 미증명(`no_facts`)이고, 유형 해당과 경제적 합리성 결여만 부분 증명했다.
특수관계와 시가를 사실에서 끌어내는 증명의 모양은 다음과 같다.

```lean
-- f4 : w.tiesFromTaxpayer = [.investee (some 300)]   f5 : w.comparables = [{ amount := 100 }]
-- f6 : w.price = 50   f2 : w.decreeBefore = some 15970   f3 : w.form = .transfer
-- a1 : ¬ w.rational   a2 : w.comparableFit { amount := 100 }
refine ⟨Or.inl ⟨.investee (some 300), by simp [hf.f4], by simp [TieQualifies]⟩, ?_, ha.a1⟩
simp only [TypeMet, hf.f3]
refine ⟨100, .comparable { amount := 100 } ⟨by simp [hf.f5], rfl, ha.a2⟩, by simp [hf.f6], ?_⟩
simp [GapOk, ThresholdOff, decreeLacks, hf.f2]
```

## 증명의 강도

"증명됨"은 Lean이 확인했다는 뜻일 뿐, 그 증명이 얼마나 말해 주는지는 전제와 규칙과 목표에 달려 있다.
`scripts/ledger/strength.py`가 증명마다 약점을 계산하고, 하나도 없으면 "튼튼함"으로 센다. 사람이 등급을 적지 않는다.

| 약점 | 언제 붙는가 | 없애는 길 |
|---|---|---|
| 판단 | 증명 항이 `assessments`를 실제로 쓴다(Lean이 증명 항에서 뽑는다) | 인정사실과 근거 있는 규칙에서 그 판단을 끌어낸다 |
| 법리 | 기댄 법리의 근거가 그 판결 자신뿐이거나, 다른 근거가 일부만 말한다 | 조문이나 다른 판결에서 같은 범위를 말하는 문장을 찾아 `grounds`에 적는다 |
| 근거없음 | 법리도 조문(`basis_law`)도 적혀 있지 않다 | 기댄 조문을 인용과 함께 적는다 |
| 목표 | 목표가 `weak_goals`에 있다 | 결론 전체를 증명하거나, 법원이 판단한 범위가 바로 그 목표이면 까닭을 `goal_matches`에 적는다 |
| 미점검 | 이 기준으로 다시 읽지 않았다(`strength.reviewed`가 없다) | 전제·규칙·목표를 다시 읽는다 |

- 규칙도 전제처럼 원문 인용을 단다. `rules.json`의 법리마다 `grounds`에 근거 문장을 글자 그대로 적고, `strength.py --check`(CI)와
  `--sources`(원문 저장소가 있는 곳)가 대조한다. 모양은 `strength.py` 머리말에 있다.
- `scope: "full"`은 그 문장이 규칙이 말하는 범위를 다 말할 때만 쓴다. 일반 원칙은 다른 판결에 있지만 이 사건 유형으로 넓힌
  마지막 한 걸음이 이 판결에만 있으면 `partial`이다.
- 같은 사건의 원심·환송 판결, 같은 당사자의 다음 연도 사건처럼 사실상 같은 다툼이면 `not_for`에 적어 근거로 세지 않는다.
- 이 판결을 인용한 뒤의 다른 대법원 판결은 그 법리를 스스로 말하고 자기 사건에 적용했을 때만 근거가 된다.
- 다툰 판단을 그대로 전제로 받고, 거기서 결론까지 규칙이 하는 일이 없으면 증명으로 두지 않는다(`unproved_kind: "circular"`).
- 튼튼함도 사람 검토를 대신하지 않는다.

## 하급심 판결문을 쓰는 경우

대장에 `lower_sources`가 있으면 원심(문장 번호 `a…`)과 제1심(`b…`) 판결문의 문장이 함께 들어 있다.
대법원 판결문이 적지 않은 사실(출자비율, 임원 지위, 거래가액, 날짜 등)을 여기서 가져올 수 있다.

1. `a…`·`b…` 문장도 모두 분류한다. 하급심의 "인정사실", "기초사실", "다툼 없는 사실" 부분이 `fact`다.
   당사자 주장은 `claim`, 하급심의 법적 판단은 `judgment`다.
2. 하급심 문장을 출처로 쓰는 명제에는 `accepted`를 단다.
   - `{"how": "affirmed", "src": "s12", "quote": "…"}`: 대법원이 그 사실인정(또는 판단)을 수긍한 구절이 있다.
   - `{"how": "undisturbed", "note": "…"}`: 그 사실은 상고이유로 다투어지지 않았고 대법원이 파기하지 않았다.
     note에 무엇을 보고 그렇게 판단했는지 적는다(예: "상고이유는 시가 산정만 다투었고 출자비율은 다툼 없는 사실로 인정됨").
3. 쓸 수 없는 것: 대법원이 파기 사유로 삼은 사실인정·판단, 채증법칙 위반·심리미진으로 지적한 부분,
   대법원이 달리 본 부분, 하급심이 소개한 당사자 주장, 제1심 인정 가운데 원심이 고치거나 받아들이지 않은 부분.
   제1심(`b…`) 문장은 원심이 제1심 이유를 인용했거나 같은 사실을 인정했을 때만 쓴다.
4. 하급심의 **평가적 판단**(합리성, 시가보다 낮다 등)은 사실이 아니다. 대법원이 수긍했으면 `assessments`에 넣을 수 있다.
5. 사실에서 규칙으로 끌어낼 수 있게 된 요건은 `assessments`에서 뺀다(예: 출자비율이 있어 `Related w`가 증명되면
   `Related w` 판단 전제를 지운다). 끌어낼 수 없으면 그대로 둔다. 판단 전제를 줄이려고 명제를 구절보다 넓게 쓰지 않는다.
6. 경제적 합리성(`w.rational`)은 판례가 "제반 사정을 종합해 판단한다"고 하므로 사실에서 끌어내는 규칙이 없다. 판단 전제로 둔다.

## 검토자가 보는 것

1. `findings`의 `quote`가 법원이 인정한 사실인가(주장·배척된 인정·편집자 요약이 아닌가).
2. 명제가 `quote`보다 더 말하지 않는가. 숫자·날짜·방향(높다/낮다, 누가 누구에게)이 맞는가.
3. `findings`에 평가적 판단이 숨어 있지 않은가(예: 위치 인자로 넣은 `deFacto := true`, 법원 판단으로만 정해지는 값).
4. `assessments`가 결론 자체를 되풀이하지 않는가. 그 판단을 말하는 구절이 실제로 있는가.
5. `court_conclusion`이 판결문과 맞는가.
6. 문장 분류에서 당사자 주장이 `fact`로 들어가지 않았는가.
7. 하급심 출처 명제의 `accepted`가 맞는가. 대법원이 파기·배척한 인정이 아닌가. 제1심 문장을 원심이 받아들였는가.
8. 틀린 것은 고치고, 고친 뒤 증명이 안 되면 미증명으로 바꾼다. 증명을 살리려고 전제를 더하지 않는다.
