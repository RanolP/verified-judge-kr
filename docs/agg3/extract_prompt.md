# 옮기기 지침 (agg3: 이득액·수뢰액·연간 포탈세액 가중처벌)

공통 규칙은 `docs/ledger_guide.md`, 어휘와 규칙은 `VerifiedJudgeKr/Crim/AmountTier/Rules.lean`, 허용 목표는 `docs/agg3/rules.json`이다. 셋을 먼저 읽는다.

## 쟁점

한 판결에서 "가중처벌 조항(몇 호)에 해당하는가"를 법원이 판단한 죄마다 쟁점 하나를 둔다(`사건번호-1`, `-2`, …). 보통 1~2개다. 가중처벌과 무관한 쟁점은 만들지 않고 문장 분류만 한다. 추징·과세처분 적법성은 다루지 않는다.

결론(`court_conclusion`):
- `aggravated`: 가중처벌 조항에 해당한다고 했거나 그렇게 본 원심을 받아들였다. 목표는 `Aggravated w n`(n은 적용한 호).
- `not_aggravated`: 해당하지 않는다고 했다(무죄·본죄로 처단, 그 취지의 파기 포함). 목표는 `Excluded w`.
- `fine_basis`: 벌금 병과 기준 수뢰액(2011도4260뿐).
- `undetermined`: 심리 미진 등으로 결론을 환송심에 맡겼다. 항상 미증명(`court_undetermined`).
- `other`: 액수·죄수만 판단했고 가중처벌 여부는 말하지 않았다. 항상 미증명.

## 순환 금지

먼저 그 판결에서 **다툰 점**(상고이유·직권판단의 대상)이 무엇인지 적는다(`note`). 다툰 점에 대한 법원의 평가는 `assessments`에 넣지 않는다.
- 죄수(포괄일죄인가)를 다퉜으면 `singleIntent`·`sameMethod`·`sharedInterest`와 그 부정을 전제로 받지 않는다.
- 가액을 산정할 수 있는지를 다퉜으면 `unascertainable`을 받지 않는다.
- 본죄의 성립(공모, 고의, 직무관련성, 기망 등)을 다퉜으면 `baseCrime`을 그 쟁점의 전제로 받는 것이 순환인지 본다. 쟁점이 "액수·호"이고 법원이 본죄의 유죄를 따로 판단해 확정했으면 `baseCrime`을 받아도 된다(note에 적는다). 본죄의 성립 자체가 결론을 가른 판결이면 받지 않는다.
- 액수(시가 얼마, 부담을 빼는지)를 다퉜으면 법원의 결론 액수를 사실로 적지 않는다. 재료(시가, 채권최고액, 받은 돈)를 사실로 적고 규칙이 계산하게 한다.
- 위 때문에 증명이 안 되면 `unproved`로 두고 `unproved_reason`을 "순환: …"으로 시작한다(`unproved_kind`는 `no_facts` 또는 `rule_gap`).

## 부정 결론

`Excluded w`는 알려진 사실에서만 선다. 판결이 말하지 않은 것(`none`)에서 끌어내지 않는다. `¬ w.sharedInterest`를 뒷받침하는 구절이 없거나 그것이 다툰 점이면 `Excluded w` 대신 미증명으로 두고 `partial`로 `w.sharedInterest ∨ Excluded w`를 증명한다. 결론보다 약한 것은 모두 `partial`이다.

## 날짜

- `endedOn`은 마지막 행위일, `startedOn`은 첫 행위일이다. 구절이 월까지만 말하면 정확한 날을 지어내지 않고 `endedNotBefore`에 그 달 1일을 적는다. `endedNotBefore := some d`는 "마지막 행위가 d 이후"라는 뜻이다.
- `lowerOn`은 【원심판결】 줄의 원심 선고일이다. 그 줄은 `lower`로 분류하고 출처로 쓴다. 제1심 판결이라 원심이 없으면 `none`이다.
- `citedOldBefore`는 참조조문(m…)이나 본문이 "구 …법(YYYY. M. D. 법률 제N호로 개정되기 전의 것)"이라고 적었을 때 그 **개정법의 시행일**을 적는다. 판결문은 공포일을 적으므로 `index.tsv`에서 시행일을 찾는다(2005. 12. 29. 공포 제7767호는 2006. 3. 30. 시행).
- 선고일·사건번호로 행위일을 짐작하지 않는다. 날짜가 하나도 없으면 미증명 `no_facts`다.

- 날짜 칸이 비었다는 사실(`w.endedOn = none`, `w.endedNotBefore = none`, `w.lowerOn = none`, `w.citedOldBefore = none`)은 판결문 전체에 그 표기가 정말 없을 때 `"src": "whole"`(quote 없음)로 적을 수 있다. `Applies`가 앞 칸이 비었음을 요구하는 갈래에서 쓴다.

## 액수

- `acts`는 한 줄에 한 행위다. 판결문이 합계만 적었으면 합계를 한 줄로 적는다. `exhaustive = true`는 판결문이 그 죄의 액수를 빠짐없이 적었을 때만(합계라고 했거나 하나뿐인 행위의 액수) 쓰고 구절을 단다.
- 행위 하나면 `multi = some false`, 여럿이면 `some true`. 이것도 구절이 있어야 한다.
- 포괄일죄·여러 행위면 `DatesOk` 때문에 `startedOn`(조항 시행 뒤)이나 각 행위의 날짜가 있어야 한다.
- 조세포탈은 `year`, 각 행위의 `period`를 적고 `endedOn`은 그 연도의 마지막 기수일로 적는다. `.cit`·`.vat1`·`.vat2`·`.pit`는 그 기한이 당시 법과 맞을 때만 쓰고, 판결문이 기수일을 적었으면 `.on 날짜`를 쓴다.
- 옛 뇌물(1990. 12. 31. 전)의 `Excluded w`에는 `foreignGiver = some false`가 있어야 한다. 구절이 없으면 `¬ DomesticOk w ∨ …` 꼴로 부분 증명하거나 미증명으로 둔다.

## 증명의 모양

통과한 예: `docs/agg3/ledger/2004고합490.json`(적극), `2005고합694.json`(소극, `AllUnder`), `2000도4880.json`(조세 연간 합산).
규칙을 고칠 때마다 증명의 꼴이 바뀌었으므로 가장 가까운 대장을 보고 쓴다.

- 하나의 죄(`OneCrime`)에는 재산범죄면 피해자가 하나라는 구절(`victimsDiffer = some false`), 뇌물이면 공여자가 하나라는 구절
  (`giversDiffer = some false`)이 필요하다. 구절이 없으면 증명을 내린다.
- 조세는 피고인이 납세의무자이거나 행위자라는 구절(`outsider = some false`)이 필요하다.
- 1990. 12. 31. 전 뇌물은 공여자가 외국인이 아니라는 구절이 필요하다.
- 내용 없는 부분 증명(`Covered w`, `baseCrime ∧ Covered w`)은 두지 않는다.
