# 사건 당시 법령 점검: tort766·lease3·pit96·traffic3·wage36·lux13

기준 커밋 63913684. 읽기와 재현만 했고 여섯 영역의 docs·lean 폴더는 고치지 않았다. 사람 검토 전이다.

## 요약
- 어긋남 13건(A1~A13)을 재현했다. 기준 시점이 있는 증명·부분 증명 가운데 그 시점에 걸리는 것은 없다.
- 쟁점 표의 '확인 못 함'은 31건이다: tort766 25건(1960년 전 의용민법, 헌재 결정문, 2007년 전 국가 5년의 예산회계법)과 pit96 6건(국세청훈령 980호). "틀렸다"가 아니라 저장소 원문이 없어 대조하지 못했다는 뜻이다.
- '시점 없음' 140건은 판결문에 사건 날짜가 없다. 어긋남 구간에 드는지 알 수 없다. 선고일이 주된 관문(A1~A3, A9)보다 앞선 것은 없지만, 예컨대 wage36 83도1850-1(1984-04-10 선고)은 퇴직이 1980-12-31 전일 수 있다.

## 한계
- 기준 시점은 대장의 findings·assessments에 적힌 날짜(판결문 인용을 옮긴 전제)에서 뽑았고, 거기 날짜가 없는 쟁점은 판결문을 읽어 정했다('판결문:' 표시).
  판결문에도 사건 날짜가 없으면 '시점 없음'이다. 상한(예: 예정신고일 전)만 있는 것도 '시점 없음'에 넣고 상한을 적었다.
- 쟁점 표의 '맞음'은 아래 대조 범위 안에서의 판정이다. pit96·wage36은 관문 날짜와 '수치 대조' 표의 값을, lux13은 시행일·기준값·해당 호의 유무를 본 것이다. 증명 안의 모든 갈래를 하나씩 따라간 것이 아니다.
- 날짜 필드가 여럿이면 모두 적었고 어느 것이 기준일인지는 영역 규칙(양도일, 사고일, 퇴직일 등)을 따랐다.

## 대조한 범위(LEGALIZE_KR)
| 법령 | 확인한 것 |
|---|---|
| 민법 | 37개 판의 제766조: 1960-01-01 제정본과 2020-10-20 개정(③ 추가) 두 문언뿐. 부칙(471호) 제8조: 구법 기간이 지나지 않은 권리에는 새 시효 규정 |
| 주택임대차보호법 | 1981 제정본 제3조와 부칙 ②, 3682호 부칙 ④, 4188호 부칙 ②③ |
| 출입국관리법 | 제88조의2 갈음 문언은 2002-12-05 개정(시행 2003-03-06)부터. 2002-03-30 시행본에는 없음 |
| 교통사고처리특례법 | 16개 판의 제3·4조를 차례로 비교. 시행령: 제4~6조 시행일 1982-06-30. 제정본(시행 1982-01-01)과 부칙 ②. 개정 관문 1993-07-01, 1995-07-01, 2009-12-22, 2010-01-25, 2017-12-03, 2025-06-04 |
| 도로교통법·시행령 | 16037호: 2019-06-25 시행(0.03%). 그 전 0.05%, 1989-10-20 전 시행령의 0.5mg/ml도 같은 값 |
| 근로기준법 | 제30조: 1953본(청구 시 7일), 1961-12-04본(청구 시 14일), 1975-01-01 시행본(청구 시 14일), 1980-12-31 시행본(사유 발생 때부터 14일, 1996년 판까지 같음). 7465호(2005-07-01): 112조 ② 반의사불벌, 부칙 ② 적용례는 36조의2에만 |
| 퇴직급여법 | 16개 판 제9조의 14일 문언, 7379호 부칙(2005-12-01), 10967호(2012-07-26) |
| 주택임대차보호법 시행령 | 소액 구간: 11441(1984-06-14, 300/200만), 12283(1987-12-01, 500/400만), 12930~33254의 금액이 `limit` 표와 같다. 법률 3조 ① 대항요건 문언은 개정에도 유지, 3조의2는 1989-12-30 신설 |
| 지방세법 | 112조의2 ① 판별 문언(A13). 2743·3757·4128·5615·7013·7332·7843·8835·9133·10416·16194호의 시행일(7013·9133호는 부칙 단서) |
| 지방세법 시행령 | 6667(1973-04-01)·12783(1990-01-01)·13033(부칙: 1990-06-01부터 적용), 7532~16673호의 고급주택 기준값, 17052·17447호의 65㎡·100㎡ |
| 지방세법 시행규칙 | 78조의4·46조의2의 유흥·오락장 호(A10~A12) |
| 국가재정법 | 96조 5년: 2007-01-01 시행 |
| 소득세법·시행령 | 부칙의 양도 적용례: 2705호(1975-01-01 시행), 3271(1980-12-13 공포 후), 3576(1983-01-01), 4281(1991-01-01), 9698(1980-01-01), 12767(1989-08-01), 14083(1994-01-01) |
| 소득세법·시행령(1996~) | 4803·6051·6781·7837·8144·14860·16556·17751·19254호의 시행일과 양도 적용례 |

확인 못 함: 의용민법, 재정법·예산회계법의 국가 5년 조문(2007년 전; 지방재정법 53조는 1964년 판부터 5년으로 확인), 헌재 결정문, 국세청훈령 980호(1987-01-26),
거소신고 갈음의 근거.

## 수치 대조: pit96·wage36
규칙과 증명에 나오는 기간·금액·비율·기준 수치를 모두 뽑았다(`Rules.lean`의 숫자와 대장 goal·proof의 숫자).

| 영역 | 규칙의 값 | 당시 법령 | 판정 |
|---|---|---|---|
| pit96 | `WithinYear`(1년): `specOneYear` | 12767호(1989-08-01) 제170조 ④ 2호 다목 '1년 이내' | 같음(말일 처리는 아래 '갈리는 것') |
| pit96 | `WithinYear`: `shortOneYear` | 14860호 제166조 ④ 1호 나목 '1년 이내' | 같음 |
| pit96 | `directiveOneYear`: 1987-01-26, 1년 | 국세청훈령 980호 | 확인 못 함(원문 없음). 이 갈래를 쓰는 89누7733-1·90누9810-1·92누7290-1·95누18567-1, 날짜(1987-01-26 전)로 이 갈래를 배제하는 86누639-1·89누8071-1 |
| pit96 | `threeHouses` 3 이상 | 17751호 '3주택 이상' | 같음(시행일 경계는 A6) |
| pit96 | `twoHouses` 2 이상 | 19254호 '2주택' | 같음 |
| pit96 | 금액·세율 | `PIT/Basis/Rules.lean`에는 없다. 대장 goal·proof의 금액은 사건의 사실값이다 | 대조할 규칙 값 없음 |
| pit96 | `CeilingExceeded`(세액 한도) | 수치 없이 두 금액을 견준다. 날짜 관문 없음, 근거는 판례 | 도입 시점은 대조 못 함 |
| wage36 | 14일 | 근기법 30·36조(1980-12-31~), 퇴직급여법 9조(2005-12-01~) | 같음(그 전은 A1·A8) |
| wage36 | 형량(규칙에 값 없음): 30조 위반의 당시 벌칙 | 1953: 111조 1천환 이하 벌금, 1961: 111조 10만환, 1975: 110조의2 500만원, 1980: 109조 3년·500만원, 1989: 109조 3년·2,000만원, 5309호(1997)·7465호(2005): 112조 3년·2,000만원, 8372호(2007): 109조 3년·2,000만원 | 각 시기에 벌칙이 있다 |
| wage36 | 형량: 퇴직급여법 9조 위반 | 7379호: 31조 3년·2,000만원, 10967호: 44조 같은 값, 18038호: 3년·3,000만원, 21475호: 43조 5년·5,000만원 | 각 시기에 벌칙이 있다 |
| wage36 | 2005-07-01, 2012-07-26 반의사불벌 | 7465호, 10967호 | 같음 |

다른 영역의 수치 중 지금 증명이 쓰지 않아 대조하지 않은 것: lux13의 선박 문턱(5천만·1억·3억원), 용도변경 30·60일, 객실 수·면적 요건.

## 어긋남과 재현
실행: `source <cache>/env.sh; lake env lean <파일>`. 파일은 임시 폴더에 두었고 전문이 아래에 있다.

### A1. 근로기준법: 1980-12-31 전 퇴직에도 `Offense`가 선다 (wage36)
- 당시 법: 1953~1980년 제30조는 권리자가 청산을 요구한 때에만 지급의무(1953년 제정본은 7일, 1961-12-04 개정부터 14일).
- 고칠 곳: `VerifiedJudgeKr/Labor/WageSettlement/Rules.lean`의 `Offense`/`NonPayment`. 청구 사실을 받는 필드가 없다.
  제안: `∀ r, w.endDate = some r → 19801231 ≤ r` 또는 청구가 있었다는 필드.
- 영향: 퇴직일이 1980-12-31 전인 증명·부분 증명은 없다. 퇴직일이 없는 증명까지 막지 않으려면 위처럼 '날짜를 알면' 꼴로 둔다.
```lean
import VerifiedJudgeKr.Labor.WageSettlement.Rules
open VJK VJK.Labor.WageSettlement
-- 1973. 5. 1. 퇴직. 당시 제30조는 권리자가 청산을 요구한 때에만 7일 이내 지급의무. 청구는 없다.
def old : World :=
  { World.base with
    worker := True
    actsForOwner := True
    endKind := some .retire
    endDate := some 19730501
    owed := True
    paidWithin14 := some false }
theorem pre1980_offense : Offense old :=
  ⟨trivial, Or.inr (Or.inr trivial), trivial, trivial, Or.inl rfl⟩
#print axioms pre1980_offense
```
```
'pre1980_offense' does not depend on any axioms   (exit=0)
```

### A2. 교특법 시행 전 사고에 `Barred`가 선다 (traffic3)
- 당시 법: 1982-01-01 시행, 부칙 ② 시행 전 행위에는 종전 규정.
- 고칠 곳: `VerifiedJudgeKr/Crim/TrafficAccident/Rules.lean`의 `Art3Body`·`Art4Body`(또는 `Covered`).
  제안: `∀ a, w.accidentDate = some a → 19820101 ≤ a`. `AccidentOnOrAfter`로 걸면 사고일 없는 증명 대부분이 깨진다.
- 영향: 사고일이 1982년 전인 증명·부분 증명은 없다. `Art3Body`를 펼치는 증명은 조건 하나를 더 채워야 한다.
```lean
import VerifiedJudgeKr.Crim.TrafficAccident.Rules
open VJK VJK.Crim.TrafficAccident
-- 교통사고처리특례법 시행(1982. 1. 1.) 전인 1981. 5. 1. 사고
def old : World :=
  { World.base with
    accusedDrove := true
    whileDriving := true
    charge := .injury
    accidentDate := some 19810501
    raised := none
    waivers := [⟨.victim, .beforeFirstJudgment⟩]
    explicit := fun _ => True }
theorem pre1982_barred : Barred old :=
  Or.inl ⟨⟨⟨rfl, Or.inl rfl, Or.inl rfl⟩, ⟨_, List.mem_singleton.2 rfl, by decide, trivial, Or.inl rfl⟩⟩, trivial⟩
#print axioms pre1982_barred
```
```
'pre1982_barred' depends on axioms: [propext]   (exit=0)
```

### A3~A5. 주택임대차 (lease3)
- A3 `Opposable`: 부칙 ② 단서상 법 시행(1981-03-05) 전에 물권을 취득한 제3자에게는 효력이 없는데 선다.
  고칠 곳: `Civil/Lease/Rules.lean`의 `Opposable`(또는 `OppDefeated`): 상대방 기준일이 19810305 이후. 영향: 83다카116-1은 `¬ Opposable`이라 그대로.
- A4 `Priority`: 우선변제권 신설(1989-12-30) 전에 끝난 배당에도 무담보 채권자 상대로 선다. 담보물권자 갈래에만 19891230 관문이 있다.
  고칠 곳: `Priority`에 `∀ c, w.demandCutoff = some c → 19891230 ≤ c`. 영향: 종기가 그 전인 `Priority` 증명 없음.
  갈리는 점: 부칙 ②는 존속 중인 임대차에 적용한다고 하고 ③은 담보물권자만 제외한다. 그 전 확정일자의 효력은 정하지 않는다. 위 재현은 배당 자체가 시행 전인 경우만 말한다.
- A5 `AltPerfected`: 갈음 조문(2003-03-06 시행) 전의 신고에도 선다.
  고칠 곳: `AltPerfected`에 신고일 관문. 영향: 2014다218030, 2015다14136-2, 2015다254224, 2015다254507의 신고일은 모두 그 뒤라 그대로.
  갈리는 점: 조문 전에도 판례·행정 실무로 같은 효력을 인정할 수 있다는 견해가 있을 수 있다. 그 근거는 이번에 확인하지 못했으므로 관문을 둘지는 사람이 정한다.
```lean
import VerifiedJudgeKr.Civil.Lease.Rules
open VJK VJK.Civil.Lease
-- (1) 법 시행(1981. 3. 5.) 전 1981. 2. 1. 에 물권을 취득한 제3자 (법률 제3379호 부칙 ②단서: 효력 없음)
def w1 : World := { World.base with
    leased := true
    premises := .dwelling
    delivered := some 19810101
    registered := some 19810101
    rival := .secured
    rivalDate := some 19810201 }
theorem pre1981_opposable : Opposable w1 :=
  ⟨⟨rfl, Or.inl rfl⟩, 19810201, rfl, 19810101, by decide, _, _, rfl, rfl, by decide, by decide⟩
-- (2) 1988년에 배당요구 종기가 지난 절차 (확정일자 우선변제권은 1989. 12. 30. 신설)
def w2 : World := { World.base with
    leased := true
    premises := .dwelling
    delivered := some 19880101
    registered := some 19880101
    fixedDate := some 19880101
    rival := .creditor
    rivalDate := some 19880301
    demandCutoff := some 19880601 }
theorem pre1989_priority : Priority w2 :=
  ⟨⟨rfl, Or.inl rfl⟩, Or.inr ⟨Or.inr rfl, 19880301, rfl, ⟨⟨19880101, by decide, _, _, rfl, rfl, by decide, by decide⟩,
    19880101, rfl, by decide⟩, fun h => absurd h (by simp [w2])⟩⟩
-- (3) 출입국관리법 제88조의2 시행(2003. 3. 6.) 전인 2000년의 체류지 변경신고
def w3 : World := { World.base with
    delivered := some 20000101
    altReport := some 20000101 }
theorem pre2003_alt : AltPerfected w3 := ⟨_, _, rfl, rfl⟩
#print axioms pre1981_opposable
#print axioms pre1989_priority
#print axioms pre2003_alt
```
```
'pre1981_opposable' does not depend on any axioms
'pre1989_priority' depends on axioms: [propext]
'pre2003_alt' does not depend on any axioms   (exit=0)
```

### A6. 3주택 갈래가 2002-10-01~12-01 양도를 빠뜨린다 (pit96)
- 당시 법: 17751호는 공포일(2002-10-01) 시행, 시행 뒤 양도분에 적용. 2개월 경과조치(부칙 제4조 ②)는 시행 전에 매매계약을 맺은 경우에만이다.
- 규칙 `DealKind.threeHouses`는 `DecHas w 17751 20021202`라 그 사이의 양도 전부를 뺀다(정의 주석에 의도라고 적혀 있음). 그래서 `¬ DealKind`가 증명된다.
- 고칠 곳: `PIT/Basis/Rules.lean`의 `threeHouses`. 계약일(또는 '시행 전 계약 없음') 필드를 두고 관문을 20021001로. 영향: 그 기간 양도인 증명 없음.
- 갈리는 점: 계약일이 판결문에 없을 때 빼는 것은 충분조건만 두는 설계다. 문제는 그 부정(`¬ DealKind`)이 결론 쪽에 쓰일 수 있다는 것이다.
```lean
import VerifiedJudgeKr.PIT.Basis.Rules
open VJK VJK.PIT.Basis
-- 2002. 11. 1. 양도, 3주택. 제17751호 부칙의 일반 적용례로는 새 규정 대상(시행 전 계약이 없으면 2월 경과조치 밖).
def w : World :=
  { World.base with
    transferDate := some 20021101
    asset := .realty
    isHouse := true
    housesOwned := some 3 }
theorem three_houses_missed : ¬ DealKind w := by
  intro h
  cases h <;> simp_all [w, World.base, EraB, EraC, EraD, StdEra, Dec1996, Dec1996Off, DecHas, DecLacks, LawHas, LawLacks, Has, Lacks, WithinYear]
#print axioms three_houses_missed
```
```
'three_houses_missed' depends on axioms: [propext, Quot.sound]   (exit=0)
```

### A7. 교특법 제4조 시행(1982-06-30) 전 사고에 보험 특례 `Barred`가 선다 (traffic3)
- 당시 법: 제정 부칙 ① 단서가 제4조~제6조의 시행일을 대통령령에 맡겼고, 교특법 시행령(10864호, 1982-07-09)은 1982-06-30부터로 정했다(1994년 판 제6조도 같다). 법 시행일(01-01)과 다르다.
- 고칠 곳: `Crim/TrafficAccident/Rules.lean`의 `Art4Body`(또는 `Insured`): `∀ a, w.accidentDate = some a → 19820630 ≤ a`. A2의 19820101 관문과 따로 필요하다.
- 영향: 사고일이 1982-06-30 전인 증명·부분 증명 없음. `Art4Body`를 채우는 증명은 조건 하나를 더 채워야 한다.
```lean
import VerifiedJudgeKr.Crim.TrafficAccident.Rules
open VJK VJK.Crim.TrafficAccident
-- 제4조 시행(1982. 6. 30.) 전인 1982. 3. 1. 사고, 전액 보상 보험, 처벌불원 의사 없음
def early (k : PolicyKind) : World :=
  { World.base with
    accidentDate := some 19820301
    charge := .injury
    policies := [⟨k, none⟩]
    art4Policy := fun _ => True }
theorem before_art4_barred (k : PolicyKind) : Barred (early k) :=
  Or.inr ⟨⟨⟨rfl, Or.inl rfl, Or.inl rfl⟩, ⟨_, List.mem_singleton.2 rfl, rfl, trivial⟩⟩, trivial⟩
#print axioms before_art4_barred
```
```
'before_art4_barred' depends on axioms: [propext]   (exit=0)
```

### A8. 퇴직급여법 시행(2005-12-01) 전 퇴직에도 `.rba` 의무의 `Offense`가 선다 (wage36)
- 당시 법: 7379호 부칙 제1조(2005-12-01 시행). 그 전 퇴직금은 근로기준법 문제다.
- 고칠 곳: `Labor/WageSettlement/Rules.lean`의 `Offense`(또는 `Terminated`): `w.charge = .rba → ∀ r, w.endDate = some r → 20051201 ≤ r`.
- 영향: `.rba`를 쓰는 증명·부분 증명 5건(2009도8248-1, 2015도15317-2, 2020노1052-2, 2022도742-1, 2023도188-1)의 퇴직일은 모두 그 뒤라 조건을 채우기만 하면 된다.
- 실제 판결에서 시행 전 퇴직에 이 죄명이 붙는 일은 드물다. 규칙이 날짜를 보지 않는다는 점만 말한다.
```lean
import VerifiedJudgeKr.Labor.WageSettlement.Rules
open VJK VJK.Labor.WageSettlement
-- 2003. 5. 1. 퇴직. 근로자퇴직급여 보장법(2005. 12. 1. 시행) 전인데 그 법 제9조 위반의 본문 요건이 선다
def old : World :=
  { World.base with
    charge := .rba
    worker := True
    actsForOwner := True
    endKind := some .retire
    endDate := some 20030501
    owed := True
    paidWithin14 := some false }
theorem pre2005_rba_offense : Offense old :=
  ⟨trivial, Or.inr (Or.inr trivial), trivial, trivial, Or.inl rfl⟩
#print axioms pre2005_rba_offense
```
```
'pre2005_rba_offense' does not depend on any axioms   (exit=0)
```

### A9. 1975년 전 양도에도 `OldActualEra ∧ Law1975`가 선다 (pit96)
- 당시 법: 규칙이 옮긴 조문은 1975-01-01 시행 전부개정법(2705호, 부칙 제1·2조)부터의 것이다. 정의 주석도 1975~1982년 양도분이라 적는다.
- 고칠 곳: `PIT/Basis/Rules.lean`의 `OldActualEra`·`Law1975`(또는 `DealKind`·`Unclear`를 쓰는 결론 쪽): `∀ t, w.transferDate = some t → 19750101 ≤ t`.
- 영향: 양도일이 1975년 전인 증명·부분 증명 없음(가장 이른 것 86누399-2, 1975-02-10). `OldActualEra`를 채우는 증명은 조건 하나를 더 채워야 한다.
```lean
import VerifiedJudgeKr.PIT.Basis.Rules
open VJK VJK.PIT.Basis
-- 1970. 5. 1. 양도. 1975. 1. 1. 시행 전부개정법의 시기가 아닌데 '1975~1982년 실지거래가액 시기'가 선다
def w : World := { World.base with transferDate := some 19700501 }
theorem pre1975_old_actual : OldActualEra w ∧ Law1975 w := by
  simp [OldActualEra, Law1975, LawLacks, Lacks, w, World.base]
#print axioms pre1975_old_actual
```
```
'pre1975_old_actual' depends on axioms: [propext]   (exit=0)
```

### A10~A12. 지방세법 시행규칙 관문이 당시 호의 유무와 다르다 (lux13)
`VerifiedJudgeKr/LocalTax/Luxury/Rules.lean`. 규칙 주석은 "시행규칙 이력은 확인하지 못해"라고 적지만 LEGALIZE_KR에 `kr/지방세법/시행규칙.md`(125판)가 있다.

| 시행일(내무부령) | 유흥·오락장 호 |
|---|---|
| 1979-01-01(280)~ | 78조의4 ① 8호: 특수유흥·유흥전문 음식점(1980-06-10·1982-03-25 문언 변경, 1983-06-01부터 무도유흥음식점) |
| 1980-06-10(322)~1984-05-11 | 같은 항 7호: 골프연습장 |
| 1984-05-12(414) | 7호가 없다(부칙: 공포한 날 시행) |
| 1985-09-02(436)~1989-12-31 | 8호: 무도유흥음식점과 일반유흥음식점 중 룸살롱 |
| 1990-01-01(499, 1989-11-13 공포) | 46조의2 ① 5호로 옮김. 그 전의 46조의2는 다른 내용(토지 잠정등급) |
| 1993-09-10(592) / 1996-01-01(668, 1995-12-30 공포) | 5호 문언 변경 |

- **A10 `OtherVenue.golfRange`**: 19820701~19891113로 되어 있어 호가 없어진 뒤에도 선다. 고칠 곳: 구간을 19800610~19840512로, `ruleBefore` 상한도 414로. 영향: `golfRange`를 쓰는 85누10-2(1982-07-01)는 그대로, 85누68-1(`¬ Heavy`, 날짜 없음)은 부속토지 요건으로 증명해 영향이 없다.
- **A11 `RoomVenue`**: (i) 1985-09-02~1989-11-12에 룸살롱 갈래가 없어 '들지 않는다'가 증명된다. (ii) `roomOld`·`bath`·`golfRange`·`DanceVenue` 경계의 19891113은 499호 공포일이고 시행일은 19900101이다. (iii) `room93`의 끝 19951230은 668호 공포일이고 시행일은 19960101이다(`roomGap`·`danceGap`도 같다).
  고칠 곳: 1985-09-02~1989-12-31 갈래를 `roomOld`에 더하고 공포일 경계를 시행일로 바꾼다. 영향: 97누9154-1은 `ruleBefore 668`로 고르므로 그대로. 사고 구간(1989-11-13~12-31, 1995-12-30~31)의 증명은 없다.
- **A12 `DanceVenue.danceOld`**: 시작 19820424는 판결문에서 가져온 날이고, 호는 1979-01-01부터 있다. 그 전 날짜에는 '들지 않는다'가 증명된다. 고칠 곳: 시작을 19790101로(1983-06-01 전 문언은 '유흥음식점' 전반이라 요건 범위는 따로 판단). 영향: 89누3922-1·2는 `ruleBefore 499`로 고르므로 그대로.
```lean
import VerifiedJudgeKr.LocalTax.Luxury.Rules
open VJK VJK.LocalTax.Luxury

-- (가) 1987. 3. 1. 골프연습장: 그 호는 내무부령 제414호(1984. 5. 12.)에서 빠졌는데 고급오락장 종류에 든다
def golf87 : World := { World.base with date := some 19870301, venue := .golfRange }
theorem golfRange_after_removal : OtherVenue golf87 :=
  .golfRange ⟨by simp [DecreeV, inForce, golf87, World.base], by simp [RuleV, inForce, golf87, World.base]⟩ rfl

-- (나) 1987. 3. 1. 객실을 둔 유흥주점(룸살롱 호가 있던 때): '종류에 들지 않는다'가 증명된다
def room87 : World :=
  { World.base with
    date := some 19870301
    venue := .bar
    roomCount := some 5
    hostesses := true }
theorem room87_not_listed : ¬ RoomVenue room87 := by
  intro h
  cases h <;> simp_all [OldRule, DecreeV, RuleV, inForce, room87, World.base]

-- (다) 1981. 9. 1. 무도유흥음식점(유흥음식점 호가 있던 때)
def dance81 : World := { World.base with date := some 19810901, venue := .danceBar }
theorem dance81_not_listed : ¬ DanceVenue dance81 := by
  intro h
  cases h <;> simp_all [OldRule, DecreeV, RuleV, inForce, dance81, World.base]

-- (라) 1989. 12. 1. 객실 1개 유흥주점: 제499호(1990. 1. 1. 시행)의 갈래가 시행 전에 선다
def room89 : World := { World.base with date := some 19891201, venue := .bar, roomCount := some 1 }
theorem room89_listed : RoomVenue room89 :=
  .roomOld ⟨by simp [DecreeV, inForce, room89, World.base], by simp [RuleV, inForce, room89, World.base]⟩
    (Or.inl rfl) ⟨1, rfl, Nat.le_refl 1⟩

#print axioms golfRange_after_removal
#print axioms room87_not_listed
#print axioms dance81_not_listed
#print axioms room89_listed

-- (마) 1995. 12. 31.: 제668호는 1996. 1. 1. 시행인데 제592호 갈래가 1995. 12. 30.에 끝나 '들지 않는다'가 증명된다
def room95 : World :=
  { World.base with
    date := some 19951231
    venue := .bar
    roomCount := some 5
    hostesses := true
    roomCentered := True }
theorem room95_not_listed : ¬ RoomVenue room95 := by
  intro h
  cases h <;> simp_all [OldRule, DecreeV, RuleV, inForce, room95, World.base]
#print axioms room95_not_listed
```
```
'golfRange_after_removal' depends on axioms: [propext]
'room87_not_listed' depends on axioms: [propext]
'dance81_not_listed' depends on axioms: [propext]
'room89_listed' depends on axioms: [propext]
'room95_not_listed' depends on axioms: [propext]   (exit=0)
```

### A13. 추징(`Recaptured`)의 1975~1984년 기간·대상이 당시 조문과 다르다 (lux13)
| 지방세법 112조의2 ① | 대상 | 기간 |
|---|---|---|
| 2743호(1975-01-01)~ | 취득세를 납부한 토지 | 취득일부터 5년 |
| 2945호(1977-01-01)~ | 토지 | 2년 |
| 3757호(1985-01-01)~ | 토지나 건축물 | 5년 |
- 고칠 곳: `LocalTax/Luxury/Rules.lean`의 `Recaptured`. 구간을 셋으로 나누고(19770101 경계는 `LawV w 0 2945`), 1984년까지는 `w.object = .land`를 요구한다. 2743호 ②의 증축·개축 조항은 별개라 옮길지 따로 본다.
- 영향: 93누74-2(1990년)는 그대로. 85누10-2는 `Recaptured`를 쓰지 않고 2년을 목표에 직접 적는다(1982년이라 기간은 맞다).
```lean
import VerifiedJudgeKr.LocalTax.Luxury.Rules
open VJK VJK.LocalTax.Luxury

-- (가) 1978. 3. 취득한 건축물이 1979. 3. 골프장용이 됨: 당시 추징 대상은 토지뿐인데 추징이 선다
def bldg : World :=
  { World.base with
    tax := .acquisition
    ground := .golf
    object := .building
    inGolfCourse := true
    priorAcq := some 19780301
    date := some 19790301 }
theorem building_recaptured_1979 : Recaptured bldg := by
  refine ⟨.acqOpen rfl ⟨by simp [DecreeV, inForce, bldg, World.base], rfl, by decide⟩, rfl, by decide, by decide,
    19780301, 19790301, rfl, rfl, by decide, Or.inl ⟨by simp [LawV, inForce, bldg, World.base], by decide⟩⟩

-- (나) 1975. 2. 취득한 토지가 1978. 3. 골프장용이 됨: 당시(2743호)는 5년 안이면 추징인데 '아니다'가 증명된다
def land : World :=
  { World.base with
    tax := .acquisition
    ground := .golf
    object := .land
    inGolfCourse := true
    priorAcq := some 19750201
    date := some 19780301 }
theorem land_not_recaptured_1975 : ¬ Recaptured land := by
  rintro ⟨_, _, _, _, a, d, ha, hd, _, h⟩
  simp [land, World.base] at ha hd
  subst ha hd
  rcases h with ⟨_, h⟩ | ⟨h, _⟩
  · exact absurd h (by decide)
  · simp [LawV, inForce, land, World.base] at h
#print axioms building_recaptured_1979
#print axioms land_not_recaptured_1975
```
```
'building_recaptured_1979' depends on axioms: [propext]
'land_not_recaptured_1975' depends on axioms: [propext]   (exit=0)
```

### 재현하지 않은 의심
아래 둘은 위 재현과 같은 꼴이라 따로 증명하지 않았다.
- A11 (ii)·(iii)의 `bath`, `danceGap`, `roomGap` 경계: `roomOld`·`room93`과 같은 날짜 상수를 쓴다.
- A10의 앞쪽 경계: 골프연습장 호는 1980-06-10부터인데 규칙은 1982-07-01부터라, 그 사이 날짜에는 '들지 않는다'가 선다(A12와 같은 꼴).

아래 하나는 재현할 수 없었다.
- wage36 적용범위(상시 근로자 수): 1989년 근기법 10조는 상시 5인 이상에 적용하고, 4인 이하에 적용할 조항은 시행령 별표1이 정한다. `World`에 근로자 수 필드가 없어 가상 사건에 그 사실을 적을 수 없다. 별표1 본문은 저장소에 없어 30·36조가 4인 이하에 언제부터 적용됐는지도 확인 못 했다. 판결문에서 4인 이하가 확인되는 쟁점은 2005도8364-2(2명) 하나이고 `¬ Employer`라 영향이 없다. 상시 인원이 적히지 않은 쟁점은 적용범위를 확인하지 않았다.

앞서 의심하던 교특법 제4조는 A7로 재현했고, 근로기준법 2005-07-01 관문은 7465호 부칙으로 맞음을 확인했다.

## 법 해석이 갈리는 것
- 민법 시효(tort766): 1960년 전에 구법 기간이 이미 지났는지는 의용민법 원문이 있어야 한다. 부칙 8조 ①②의 적용은 그에 달렸다(2004다33469).
- A4, A5, A6의 '갈리는 점'. 결론을 정하지 않는다.
- 1년의 말일(pit96 `WithinYear`): 취득 1년 뒤 같은 날 양도를 '1년 이내'에서 뺀다(아래 재현). 빼는 쪽: 보유기간은 취득일을 넣어 센다. 넣는 쪽: 민법 157조의 초일 불산입. 그 날짜에 걸리는 증명·부분 증명은 없다. 바꾼다면 `t ≤ a + 10000`.
```lean
import VerifiedJudgeKr.PIT.Basis.Rules
open VJK VJK.PIT.Basis
-- 1990. 5. 1. 취득, 1991. 5. 1. 양도. 민법 제157조(초일 불산입)로는 1년의 말일이다
def w : World := { World.base with acqDate := some 19900501, transferDate := some 19910501 }
theorem lastDay_not_within : ¬ WithinYear w := by
  rintro ⟨a, t, ha, ht, _, h⟩
  simp [w, World.base] at ha ht
  subst ha ht
  exact absurd h (by decide)
#print axioms lastDay_not_within
```
```
'lastDay_not_within' depends on axioms: [propext]   (exit=0)
```
- 교특법 중상해(traffic3): 헌재 2009-02-26 2005헌마764 위헌결정 뒤, 법 개정(2010-01-25) 전 사고(2009-02-26~2010-01-24)에 규칙은 `Barred`를 낸다(아래 재현).
  문언만 옮긴 선택은 `docs/traffic3/versions.md`·README에 적혀 있다. 결정 효력을 규칙에 넣어야 한다는 쪽: 위헌 부분은 결정일부터 효력이 없다. 지금대로 두는 쪽: 결정문이 저장소 데이터에 없어 검증할 수 없다.
  넣는다면 `GroundMet`의 `.serious`를 20090226부터로 당긴다. 사고일이 그 구간인 증명·부분 증명은 없다.
```lean
import VerifiedJudgeKr.Crim.TrafficAccident.Rules
open VJK VJK.Crim.TrafficAccident
-- 헌재 2009. 2. 26. 결정 뒤, 법 개정(2010. 1. 25.) 전인 2009. 6. 1. 중상해 사고, 전액 보상 보험
def mid : World :=
  { World.base with
    accidentDate := some 20090601
    charge := .injury
    policies := [⟨.comprehensive, none⟩]
    art4Policy := fun _ => True
    seriousInjury := True }
theorem serious2009_barred : Barred mid :=
  Or.inr ⟨⟨⟨rfl, Or.inl rfl, Or.inl rfl⟩, ⟨_, List.mem_singleton.2 rfl, rfl, trivial⟩⟩, trivial⟩
#print axioms serious2009_barred
```
```
'serious2009_barred' depends on axioms: [propext]   (exit=0)
```
## 대장 대조

아래 표는 여섯 영역 대장에서 status가 proved인 쟁점(증명)과 `partial`이 있는 미증명 쟁점(부분)을 모두 읽어 만들었다. 빠진 이름은 없다.

| 영역 | 증명 | 부분 | 맞음 | 어긋남 | 시점 없음 | 확인 못 함 |
|---|---:|---:|---:|---:|---:|---:|
| tort766 | 103 | 48 | 125 | 0 | 1 | 25 |
| lease3 | 53 | 50 | 86 | 0 | 17 | 0 |
| pit96 | 42 | 81 | 61 | 0 | 56 | 6 |
| traffic3 | 37 | 13 | 11 | 0 | 39 | 0 |
| wage36 | 36 | 12 | 34 | 0 | 14 | 0 |
| lux13 | 19 | 18 | 24 | 0 | 13 | 0 |

## 쟁점별

### tort766

| 쟁점 | 종류 | 목표 | 기준 시점 | 조문 판 | 판정 |
|---|---|---|---|---|---|
| 2000다11836-1 | 부분 | ¬ ShortRunOut w 20010101 | knewOn 19980101,19980131 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2000다16893-1 | 증명 | ¬ ShortLapsed w | claimDate 19930506; knewOn 19930506 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2000다22249-1 | 증명 | Lapsed w | claimDate 19920422; knewOn 19920422 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2000다57856-1 | 부분 | longYears w = 5 | 판결문: 침수 가해 1990-01~1996-01 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2001다60392-1 | 증명 | DefenseBarred w | 판결문: 지연손해금 기산(가해) 1992-08-17 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2001다9496-1 | 증명 | ¬ ShortLapsed w | claimDate 19990415; knewOn 19960415 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2002다11441-1 | 증명 | Lapsed w | claimDate 20000223; knewOn 19961220 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2002다72156-1 | 증명 | Lapsed w | claimDate 20010915; tortOn 19930224 | 민법 766(법률 471, 1960.1.1)·부칙 8; 국가·지자체 5년(재정법·국가재정법) | 확인 못 함(국가 5년: 2007년 전 예산회계법이 저장소에 없음) |
| 2004다33469-1 | 증명 | Lapsed w ∧ ¬ obstructed ∧ ¬ grosslyUnfai | claimDate 20010217; knewOn 19511216 | 민법 766(법률 471, 1960.1.1)·부칙 8 / 의용민법 724 | 확인 못 함(1960년 전 기산: 구법 원문 없음) |
| 2004다33469-2 | 증명 | Lapsed w | claimDate 20010217; tortOn 19791231 | 민법 766(법률 471, 1960.1.1)·부칙 8; 국가·지자체 5년(재정법·국가재정법) | 확인 못 함(국가 5년: 2007년 전 예산회계법이 저장소에 없음) |
| 2004다71881-1 | 부분 | ShortLapsed w ∧ LongLapsed w | claimDate 20021212; knewOn 19990311; tortOn 19590801 | 민법 766(법률 471, 1960.1.1)·부칙 8 / 의용민법 724 | 확인 못 함(1960년 전 기산: 구법 원문 없음) |
| 2005다28082-1 | 부분 | ∀ c, c ≤ 20030901 → ¬ ShortRunOut w c | knewOn 20000901 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2005다32913-1 | 증명 | ¬ ShortLapsed w | claimDate 20030820; knewOn 20030820 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2005다51471-1 | 증명 | ¬ ShortLapsed w | 판결문: 임무해태 1996-12경 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2005다55312-1 | 부분 | ∀ c, c ≤ 20050908 → ¬ LongRunOut w c | tortOn 20000908 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2005다65579-1 | 증명 | ¬ ShortLapsed w | claimDate 20021207; knewOn 19991207 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2006다17539-3 | 증명 | ¬ ShortLapsed w | claimDate 19990504,19990930 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2006다17539-4 | 증명 | DefenseBarred w | claimDate 19990504,19990930 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2006다17539-5 | 증명 | LateAfterRelief w | claimDate 19990504,19990930 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2006다17553-4 | 부분 | specialDelay ∧ ∃ d, ReliefOn w d | claimDate 19990504,19990930 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2006다17553-5 | 부분 | ∃ d, ReliefOn w d | claimDate 19990504,19990930 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2006다35865-1 | 부분 | ShortRunOut w 19981201 | knewOn 19951101,19951130 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2006다70929-1 | 부분 | longYears w = 5 | 판결문: 가혹행위 1987-01-09 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2006다70929-2 | 부분 | longYears w = 5 | 판결문: 가혹행위 1987-01-09 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2007나4288-3 | 증명 | Lapsed w ∧ ∀ d, ¬ trustGivenOn d | claimDate 20000501; tortOn 19650622 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2007다36445-1 | 부분 | ∀ c, c ≤ addYears 20040227 (longYears w) | tortOn 20040227 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2007다65245-1 | 부분 | ∀ c, c ≤ addYears 20050128 3 → ¬ ShortRu | knewOn 20050128 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2007다83991-2 | 증명 | Lapsed w | claimDate 20070201; knewOn 20070201 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2008다88832-1 | 증명 | Lapsed w ∧ NoBarGround w | claimDate 20061119; knewOn 20031119 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2009다33754-2 | 부분 | ShortRunOut w 19801014 | barLiftedOn 19801014; knewOn 19771013 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2009다66969-1 | 증명 | DefenseBarred w | barLiftedOn 20070626; claimDate 20080710; truthFindingDate 20070626 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2009다66969-2 | 증명 | Lapsed w | claimDate 20080710; tortOn 19611231 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2009다72599-1 | 증명 | DefenseBarred w | barLiftedOn 20071127; claimDate 20080617; truthFindingDate 20071127 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2010다48561-1 | 부분 | ∀ c, c ≤ 20090414 → ¬ ShortRunOut w c | knewOn 20060414 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2010다54566-1 | 증명 | ¬ LongLapsed w | claimDate 20060831; tortOn 20040830 | 민법 766(법률 471, 1960.1.1)·부칙 8; 국가·지자체 5년(재정법·국가재정법) | 확인 못 함(국가 5년: 2007년 전 예산회계법이 저장소에 없음) |
| 2010다54566-2 | 증명 | ¬ LongLapsed w | claimDate 20060831; tortOn 20050218 | 민법 766(법률 471, 1960.1.1)·부칙 8; 국가·지자체 5년(재정법·국가재정법) | 확인 못 함(국가 5년: 2007년 전 예산회계법이 저장소에 없음) |
| 2010다71592-1 | 증명 | ¬ ShortLapsed w | claimDate 20080312; knewOn 20070725 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2010다7577-1 | 증명 | ¬ ShortLapsed w | claimDate 20080707; knewOn 20060726 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2011다36091-1 | 증명 | DefenseBarred w | barLiftedOn 20090316 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2011다54686-2 | 부분 | ¬ ShortRunOut w 20070921 | knewOn 20040924 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2011다54709-1 | 증명 | Lapsed w ∧ ¬ waived ∧ NoBarGround w | claimDate 20090605; tortOn 19801126 | 민법 766(법률 471, 1960.1.1)·부칙 8; 국가·지자체 5년(재정법·국가재정법) | 확인 못 함(국가 5년: 2007년 전 예산회계법이 저장소에 없음) |
| 2012다202819-2 | 증명 | DefenseBarred w | claimDate 20120214; truthFindingDate 20090406 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2012다203652-1 | 증명 | DefenseBarred w | claimDate 20081230; truthFindingDate 20081230 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2012다203911-2 | 증명 | DefenseBarred w | 판결문: 학살 1950-07 | 민법 766(법률 471, 1960.1.1)·부칙 8 / 의용민법 724 | 확인 못 함(1960년 전 기산: 구법 원문 없음) |
| 2012다204273-1 | 증명 | DefenseBarred w | claimDate 20090818,20120314; truthFindingDate 20090818 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2012다204273-2 | 증명 | LateAfterRelief w | claimDate 20121030; truthFindingDate 20090818 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2012다204693-2 | 증명 | DefenseBarred w | claimDate 20090406,20120406; truthFindingDate 20090406 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2012다204747-2 | 증명 | DefenseBarred w | claimDate 20100629,20130629; truthFindingDate 20100629 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2013다16602-2 | 증명 | DefenseBarred w | claimDate 20081126; truthFindingDate 20081126 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2013다200568-1 | 증명 | DefenseBarred w | claimDate 20081125,20111121; truthFindingDate 20081125 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2013다200568-2 | 증명 | LateAfterRelief w | claimDate 20120613,20120716; truthFindingDate 20081125 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2013다201844-2 | 증명 | DefenseBarred w | acquittalFinalDate 20110127; barLiftedOn 20110127; claimDate 20120201; compClaimDate 20110215; compFinalDate 20111219 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2013다202526-1 | 부분 | ShortLapsed w ∧ ∃ d, ReliefOn w d ∧ 2011 | barLiftedOn 20110603; claimDate 20111206; knewOn 19731231 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2013다203529-2 | 증명 | Lapsed w ∧ LateAfterRelief w | claimDate 20120307; tortOn 19501231; truthFindingDate 20090216 | 민법 766(법률 471, 1960.1.1)·부칙 8 / 의용민법 724 | 확인 못 함(1960년 전 기산: 구법 원문 없음) |
| 2013다205341-1 | 증명 | DefenseBarred w | acquittalFinalDate 20110414; barLiftedOn 20110414; claimDate 20120223; compClaimDate 20110427; compFinalDate 20120223 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2013다206429-1 | 부분 | ∃ d c, ReliefOn w d ∧ claimDate = some c | barLiftedOn 20090821; claimDate 20120110 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2013다209831-1 | 증명 | DefenseBarred w | acquittalFinalDate 20110224; barLiftedOn 20110224; claimDate 20120215; compClaimDate 20110314; compFinalDate 20110927 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2013다210220-1 | 증명 | LateAfterRelief w | claimDate 20120116; truthFindingDate 20090105 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2013다212646-1 | 부분 | ∃ d c, ReliefOn w d ∧ claimDate = some c | barLiftedOn 20091021; claimDate 20121019 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2013다215843-2 | 증명 | ¬ ShortLapsed w | claimDate 20110909; knewOn 20090326 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2013다217467-3 | 증명 | DefenseBarred w | claimDate 20091103,20120726,20120910; truthFindingDate 20091103 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2013다23211-2 | 부분 | LongRunOut w 19611216 ∧ ∃ d, ReliefOn w  | tortOn 19561215 | 민법 766(법률 471, 1960.1.1)·부칙 8 / 의용민법 724 | 확인 못 함(1960년 전 기산: 구법 원문 없음) |
| 2013다23464-3 | 증명 | DefenseBarred w | claimDate 20070703; truthFindingDate 20070703 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2013다23464-4 | 증명 | LateAfterRelief w | claimDate 20120629; truthFindingDate 20070703 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2013다23464-5 | 증명 | LateAfterRelief w | claimDate 20111014,20111201; truthFindingDate 20070703 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2013다23464-6 | 부분 | ReliefOn w 20070703 | truthFindingDate 20070703 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2013다67587-4 | 증명 | DefenseBarred w | 판결문: 일제강점기 강제동원(판결문이 1965년 국교정상화 전 사건임을 전제) | 민법 766(법률 471, 1960.1.1)·부칙 8 / 의용민법 724 | 확인 못 함(1960년 전 기산: 구법 원문 없음) |
| 2013다73957-3 | 증명 | DefenseBarred w | barLiftedOn 20040628; claimDate 20070416 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2014다230535-2 | 증명 | DefenseBarred w | 판결문: 1950~1978년 수술 | 민법 766(법률 471, 1960.1.1)·부칙 8 / 의용민법 724 | 확인 못 함(1960년 전 기산: 구법 원문 없음) |
| 2016다11257-1 | 증명 | Lapsed w | claimDate 20120716; knewOn 20070416 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2016다211606-2 | 증명 | LongExcluded w | 판결문: 사건 날짜 없음 | 민법 766(법률 471, 1960.1.1)·부칙 8; 2014헌바148 | 확인 못 함(결정문 원문 없음; 기준 시점도 판결문에 없음) |
| 2016다259363-2 | 증명 | LongExcluded w | acquittalFinalDate 20120608 | 민법 766(법률 471, 1960.1.1)·부칙 8; 2014헌바148 | 확인 못 함(결정문 원문 없음) |
| 2017다252987-2 | 부분 | ∃ d, ReliefOn w d | 판결문: 시정명령 2006-12-06, 합의 2007-01-15 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2018다224408-4 | 증명 | LongExcluded w | 판결문: 사건 날짜 없음 | 민법 766(법률 471, 1960.1.1)·부칙 8; 2014헌바148 | 확인 못 함(결정문 원문 없음; 기준 시점도 판결문에 없음) |
| 2018다233686-3 | 증명 | LongExcluded w | acquittalFinalDate 20111207; claimDate 20130522 | 민법 766(법률 471, 1960.1.1)·부칙 8; 2014헌바148 | 확인 못 함(결정문 원문 없음) |
| 2018다238865-3 | 증명 | LongExcluded w | 판결문: 사건 날짜 없음 | 민법 766(법률 471, 1960.1.1)·부칙 8; 2014헌바148 | 확인 못 함(결정문 원문 없음; 기준 시점도 판결문에 없음) |
| 2018다239455-1 | 증명 | LongExcluded w | claimDate 20161115; truthFindingDate 20081230 | 민법 766(법률 471, 1960.1.1)·부칙 8; 2014헌바148 | 확인 못 함(결정문 원문 없음) |
| 2018다247715-2 | 증명 | LongExcluded w | acquittalFinalDate 20150514; claimDate 20151103 | 민법 766(법률 471, 1960.1.1)·부칙 8; 2014헌바148 | 확인 못 함(결정문 원문 없음) |
| 2018다255105-1 | 부분 | LongRunOut w 19900125 | tortOn 19800124 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2018다286925-1 | 증명 | LongExcluded w | claimDate 20170515; truthFindingDate 20091117 | 민법 766(법률 471, 1960.1.1)·부칙 8; 2014헌바148 | 확인 못 함(결정문 원문 없음) |
| 2018다303653-4 | 증명 | DefenseBarred w | barLiftedOn 20181030; claimDate 20140227 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2018다47533-4 | 증명 | DefenseBarred w | barLiftedOn 20181030; claimDate 20150512 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2019다17485-4 | 증명 | DefenseBarred w | barLiftedOn 20181030; claimDate 20130311 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2019다208021-2 | 증명 | DefenseBarred w | barLiftedOn 20181030; claimDate 20141114 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2019다220526-4 | 증명 | ¬ ShortLapsed w | claimDate 20120822; knewOn 20090911; truthFindingDate 20090818 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2019다231625-1 | 증명 | LongExcluded w ∧ ¬ ShortLapsed w | acquittalFinalDate 20110113; claimDate 20120322; knewOn 20110113 | 민법 766(법률 471, 1960.1.1)·부칙 8; 2014헌바148 | 확인 못 함(결정문 원문 없음) |
| 2019다241455-1 | 증명 | ¬ ShortLapsed w | claimDate 20180313; knewOn 20170923 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2019다276307-2 | 증명 | LongExcluded w ∧ ¬ ShortLapsed w | acquittalFinalDate 20130801,20130930 | 민법 766(법률 471, 1960.1.1)·부칙 8; 2014헌바148 | 확인 못 함(결정문 원문 없음) |
| 2019다282197-2 | 증명 | ¬ LongLapsed w | claimDate 20180516; tortOn 20150521 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2019다3226-4 | 증명 | DefenseBarred w | barLiftedOn 20181030; claimDate 20130214 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2020다205455-2 | 증명 | ¬ ShortLapsed w | claimDate 20130618; knewOn 20100630 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2020다206564-2 | 증명 | ¬ ShortLapsed w | claimDate 20180530; knewOn 20171208 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2020다236848-1 | 증명 | ¬ ShortLapsed w | 판결문: 2007~2016 횡령 등 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2020다236848-2 | 증명 | ¬ ShortLapsed w | 판결문: 2007~2016 횡령 등 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2020다255375-1 | 부분 | ∀ c, c ≤ 20160822 → ¬ ShortRunOut w c | knewOn 20130822 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2021다213477-4 | 증명 | ¬ ShortLapsed w | claimDate 20150118; knewOn 20150118 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2021다220642-1 | 증명 | Lapsed w | claimDate 20181203 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2021다229588-5 | 증명 | ¬ ShortLapsed w | claimDate 20180226; knewOn 20150226 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2021다229618-3 | 부분 | ∀ c, c ≤ 20170624 → ¬ ShortRunOut w c | knewOn 20140624 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2022다206384-1 | 부분 | ∀ c, c ≤ 20210920 → ¬ ShortRunOut w c | knewOn 20180920 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2023다249456-2 | 부분 | ReliefOn w 20170223 ∧ addMonths 20170223 | barLiftedOn 20170223; claimDate 20190304; tortOn 20140304 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2024다203655-1 | 부분 | ∃ k c, knewOn k ∧ claimDate = some c ∧ a | claimDate 20210716; knewOn 20150324 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2025다211537-1 | 증명 | Lapsed w | claimDate 20211013; tortOn 20110117 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2025다211537-2 | 부분 | ¬ obstructed ∧ ∀ d, ¬ ReliefOn w d | 판결문: 증권신고 2010-12-15 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 2025다216025-2 | 증명 | ¬ ShortLapsed w | 판결문: 사건 날짜 없음 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 시점 없음 |
| 63다626-1 | 증명 | ¬ ShortLapsed w | claimDate 19621210; knewOn 19591210 | 민법 766(법률 471, 1960.1.1)·부칙 8 / 의용민법 724 | 확인 못 함(1960년 전 기산: 구법 원문 없음) |
| 65다924-1 | 부분 | ∀ c, 19610202 < c → ShortRunOut w c | knewOn 19580202 | 민법 766(법률 471, 1960.1.1)·부칙 8 / 의용민법 724 | 확인 못 함(1960년 전 기산: 구법 원문 없음) |
| 68다1896-2 | 부분 | ∀ c, 19650718 < c → ShortRunOut w c | knewOn 19620718 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 70다452-2 | 증명 | ¬ ShortLapsed w | claimDate 19680305; knewOn 19650402 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 74다3-2 | 증명 | Lapsed w | claimDate 19630121; tortOn 19630121 | 민법 766(법률 471, 1960.1.1)·부칙 8; 국가·지자체 5년(재정법·국가재정법) | 확인 못 함(국가 5년: 2007년 전 예산회계법이 저장소에 없음) |
| 74다647-1 | 증명 | Lapsed w | claimDate 19720817; tortOn 19620122 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 79다586-2 | 증명 | ¬ ShortLapsed w | claimDate 19760621; knewOn 19730621 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 80다1713-2 | 부분 | ∀ c, c ≤ 19790622 → ¬ ShortRunOut w c | knewOn 19760622 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 80다2150-1 | 부분 | ∀ c, c ≤ 19820221 → ¬ ShortRunOut w c | knewOn 19790221 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 81다1071-1 | 부분 | (∀ c, c ≤ 19800731 → ¬ ShortRunOut w c)  | knewOn 19770731; tortOn 19770731 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 83다카2022-1 | 부분 | ∃ d, demandDate = some d ∧ ¬ ShortRunOut | demandDate 19800801,19800831; knewOn 19770913 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 84다552-2 | 부분 | ∀ c, c ≤ 19850920 → ¬ ShortRunOut w c | knewOn 19820920 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 85다카693-3 | 부분 | ∀ c, c ≤ 19851027 → ¬ LongRunOut w c | tortOn 19801027 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 86다카536-1 | 부분 | ∃ k c, knewOn k ∧ claimDate = some c ∧ a | claimDate 19850202; knewOn 19820131 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 86다카536-2 | 증명 | ¬ ShortLapsed w | claimDate 19850202; knewOn 19821115 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 87다카2005-1 | 증명 | ¬ ShortLapsed w | claimDate 19861117; knewOn 19840112 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 88다카25168-1 | 부분 | ∀ c, c ≤ 19890801 → ¬ ShortRunOut w c ∧  | knewOn 19860801; tortOn 19860801 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 88다카32371-3 | 부분 | ∀ c, c ≤ 19900707 → ¬ ShortRunOut w c | knewOn 19870707 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 88다카32500-2 | 증명 | ¬ ShortLapsed w | claimDate 19900313; knewOn 19870313 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 89다카6584-1 | 증명 | ¬ ShortLapsed w | claimDate 19870502; knewOn 19861205 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 90다16474-2 | 증명 | Lapsed w | claimDate 19880903; tortOn 19730704 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 90다8152-2 | 부분 | ∀ c, c ≤ 19890819 → ¬ ShortRunOut w c | knewOn 19860819 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 90다카17153-2 | 증명 | Lapsed w | claimDate 19880725; knewOn 19840731 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 91다40146-2 | 증명 | Lapsed w | claimDate 19900820; knewOn 19851031 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 92다2011-1 | 증명 | Lapsed w ∧ ¬ waived | claimDate 19890519; knewOn 19860120 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 92다42583-1 | 부분 | ∃ k, knewOn k ∧ addYears k 3 = 19890928 | knewOn 19860928 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 92다42583-2 | 부분 | ∀ c, c ≤ 19901001 → ¬ ShortRunOut w c | knewOn 19871001,19871031 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 93다1770-2 | 부분 | ShortRunOut w 19880321 | knewOn 19850320 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 93다23879-1 | 증명 | Lapsed w | claimDate 19880912; knewOn 19880912 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 93다357-1 | 부분 | ∃ t, tortOn t ∧ addYears t 10 = 19910529 | tortOn 19810529 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 93다55845-1 | 부분 | ShortRunOut w 19910629 | knewOn 19880628 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 93다59304-2 | 부분 | ∀ c, c ≤ 19910617 → ¬ ShortRunOut w c | knewOn 19880617 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 94다13435-2 | 증명 | ¬ LongLapsed w | claimDate 19901115; tortOn 19870101,19870131 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 94다30263-1 | 증명 | ¬ ShortLapsed w | claimDate 19910724; knewOn 19890101 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 95다29895-3 | 증명 | DefenseBarred w | claimDate 19900123; knewOn 19810401,19810430 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 95다30352-1 | 증명 | ¬ ShortLapsed w | claimDate 19911205; knewOn 19881205 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 95다32228-1 | 증명 | ¬ ShortLapsed w | claimDate 19941109; knewOn 19911114 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 95다33450-1 | 증명 | ¬ ShortLapsed w | claimDate 19940806; knewOn 19940622 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 95다37421-1 | 증명 | Lapsed w | claimDate 19940502; knewOn 19910408 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 97다28780-1 | 부분 | ¬ ShortRunOut w 19960430 | knewOn 19930430 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 97다36613-1 | 증명 | ¬ LongLapsed w | claimDate 19930107; tortOn 19930107 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 97다44539-1 | 증명 | Lapsed w | claimDate 19941122; tortOn 19760929 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 98다11529-3 | 부분 | ¬ ShortRunOut w 19941201 | knewOn 19911201 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 98다30285-1 | 증명 | Lapsed w | claimDate 19950420; knewOn 19911130 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 98다34126-2 | 증명 | ¬ ShortLapsed w | claimDate 19950509; knewOn 19931130 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |
| 99다42797-1 | 증명 | ¬ ShortLapsed w | claimDate 19970927; knewOn 19960924 | 민법 766(법률 471, 1960.1.1)·부칙 8 | 맞음 |

### lease3

| 쟁점 | 종류 | 목표 | 기준 시점 | 조문 판 | 판정 |
|---|---|---|---|---|---|
| 2000다24078-1 | 부분 | LeaseCovered w ∧ EffectiveBefore w 19950 | delivered 19950803; rivalDate 19950817 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2000다24078-2 | 증명 | OppDefeated w | delivered 19950803; seniorDate 19950817 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2000다24184-1 | 증명 | OppDefeated w | registered 19970816 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2000다37012-1 | 증명 | Opposable w ∧ MovedAgainstWill w | delivered 19920930; movedDate 19950718; registered 19921123; seniorDate 19950624 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2000다44799-1 | 부분 | ∀ r : Nat, NoNoticeBefore w r | 판결문: 사건 날짜 없음 | 주임법 3조(3379, 1981.3.5) | 시점 없음 |
| 2000다47682-1 | 증명 | ¬ Opposable w | registered 19950412; rivalDate 19930807 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2000다58026-1 | 부분 | leased = true ∧ ∃ r : Nat, refDate w = s | delivered 19960112; regPublic 19960112; registered 19960112; rivalDate 19990628; seniorDate 19970319 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2000다61466-1 | 증명 | SmallDefeated w | delivered 19960124; demandCutoff 19980708; lostDate 19971226; registered 19960124 | 8조·시행령 소액 구간(11441~33254) | 맞음(시행일·금액 표 대조, 지역 구분은 대조 안 함) |
| 2000다61466-2 | 증명 | SmallDefeated w | delivered 19960725; demandCutoff 19980708; lostDate 19971121; registered 19960826 | 8조·시행령 소액 구간(11441~33254) | 맞음(시행일·금액 표 대조, 지역 구분은 대조 안 함) |
| 2000다70460-1 | 부분 | LeaseCovered w ∧ Perfected w | 판결문: 사건 날짜 없음 | 주임법 3조(3379, 1981.3.5) | 시점 없음 |
| 2000다8069-1 | 증명 | OppDefeated w | regPublic 19970730; registered 19940423; rivalDate 19970730 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2001다14733-1 | 증명 | SmallDefeated w | registered 19971227 | 8조·시행령 소액 구간(11441~33254) | 맞음(시행일·금액 표 대조, 지역 구분은 대조 안 함) |
| 2001다47535-1 | 증명 | LeaseCovered w | registered 19971119 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2001다48347-1 | 증명 | OppDefeated w | 판결문: 임차 1998-01-20 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2001다63216-1 | 부분 | LeaseCovered w ∧ registered = some 19960 | regPublic 19960627; registered 19960627 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2001다66291-1 | 증명 | ¬ Priority w | delivered 19960429; registered 19960423; rivalDate 19960429 | 3조의2(4188, 1989.12.30) | 맞음 |
| 2001다66291-2 | 증명 | ¬ Priority w | delivered 19960429; registered 19960426; rivalDate 19960429 | 3조의2(4188, 1989.12.30) | 맞음 |
| 2001다80204-1 | 부분 | ∀ r : Nat, rivalDate = some r → PriDefea | registered 19941206 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2001다84824-1 | 부분 | Perfected w ∧ ∃ r : Nat, rivalDate = som | delivered 19980301; registered 19980309; rivalDate 19900208,19900209 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2002다1796-1 | 증명 | Perfected w ∧ RegNotice w | delivered 19970204; regPublic 19970204; registered 19970204; seniorDate 19980718 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2002다20957-1 | 증명 | Perfected w ∧ RegNotice w | 판결문: 이사 1999-03-08, 말소 1999-04-17 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2002다20957-2 | 부분 | LeaseCovered w ∧ Perfected w | 판결문: 이사 1999-03-08, 말소 1999-04-17 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2002다38361-1 | 증명 | Opposable w ∧ Noticed w | delivered 19960703; fixedDate 19941010; regPublic 19971009; registered 19960703; rivalDate 20000518; seniorDate 19971010 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2002다59351-1 | 증명 | Perfected w ∧ RegNotice w | delivered 19961217; regPublic 19961217; registered 19961217 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2002다70075-1 | 부분 | LeaseCovered w ∧ Perfected w | registered 19990629; rivalDate 20010110 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2003다10940-1 | 증명 | OppDefeated w | regPublic 19981012; registered 19950509; seniorDate 19950621 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2003다12717-1 | 부분 | Housing w | 판결문: 사건 날짜 없음 | 주임법 3조(3379, 1981.3.5) | 시점 없음 |
| 2003다21445-1 | 증명 | PriDefeated w | 판결문: 전입 1988-10-18, 근저당 1997-05-15, 확정일자 1999-05-12 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2003다25461-1 | 부분 | LeaseCovered w ∧ refDate w = some 199707 | registered 19960408; rivalDate 20010510; seniorDate 19970728 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2003다2918-1 | 부분 | Housing w | 판결문: 보증금반환채무 연대보증 1995-10-14(임대차는 그 전부터) | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2004다26133-1 | 부분 | Housing w | 판결문: 사건 날짜 없음 | 주임법 3조(3379, 1981.3.5) | 시점 없음 |
| 2005다4529-1 | 부분 | LeaseCovered w ∧ registered = some 19941 | registered 19941116 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2006다17850-1 | 증명 | PriDefeated w | regPublic 19990311; registered 19970217; rivalDate 19970417 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2006다17850-2 | 증명 | PriDefeated w | regPublic 19970418; registered 19970116; rivalDate 19970417 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2006다17850-3 | 증명 | PriDefeated w | regPublic 19970516; registered 19960325; rivalDate 19970417 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2006다9255-1 | 증명 | PriDefeated w | 판결문: 사건 날짜 없음 | 주임법 3조(3379, 1981.3.5) | 시점 없음 |
| 2007다17475-1 | 부분 | AuctionTimely w ∧ Perfected w ∧ ¬ PriLos | demandCutoff 20050319; lostDate 20051017 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2007다23203-1 | 부분 | LeaseCovered w ∧ AuctionTimely w ∧ ¬ Abu | auctionReg 20040715; delivered 20040517; fixedDate 20040611; registered 20040517 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2007다38908-1 | 부분 | LeaseCovered w ∧ Perfected w ∧ ¬ NoTitle | delivered 20040226; registered 20040226 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2007다45562-1 | 증명 | SmallDefeated w | 판결문: 사건 날짜 없음 | 8조·시행령 소액 구간(11441~33254) | 시점 없음 |
| 2008다65617-1 | 부분 | LeaseCovered w ∧ Perfected w ∧ ¬ NoTitle | delivered 20051019; registered 20051019 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2009다101275-1 | 부분 | (rival = .secured ∨ rival = .creditor) ∧ | fixedDate 20050321; rivalDate 20050321 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2009다101275-2 | 부분 | SmallTiming w ∧ LocIs w .other ∧ limitAt | rivalDate 20050321 | 8조·시행령 소액 구간(11441~33254) | 맞음(시행일·금액 표 대조, 지역 구분은 대조 안 함) |
| 2009다15794-1 | 부분 | LeaseCovered w ∧ refDate w = some 200605 | rivalDate 20060509 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2009다26879-1 | 증명 | LeaseCovered w | rivalDate 19990130 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2012다45689-1 | 부분 | LeaseCovered w ∧ Perfected w ∧ ¬ NoTitle | 판결문: 임대차 체결 전후 2002-02-25 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2013다27831-1 | 증명 | Priority w | delivered 20080910; fixedDate 20080910; registered 20080910 | 3조의2(4188, 1989.12.30) | 맞음 |
| 2013다62223-1 | 증명 | SmallDefeated w | fixedDate 20111116; registered 20111116; rivalDate 20110518 | 8조·시행령 소액 구간(11441~33254) | 맞음(시행일·금액 표 대조, 지역 구분은 대조 안 함) |
| 2014다218030-1 | 증명 | AltPerfected w | altReport 20070719; delivered 20070704; fixedDate 20070704 | 출입국 88의2②(2003.3.6 시행) | 맞음(거소신고 부분은 확인 못 함) |
| 2014다32014-1 | 부분 | Housing w | 판결문: 사건 날짜 없음 | 주임법 3조(3379, 1981.3.5) | 시점 없음 |
| 2015다14136-2 | 증명 | AltPerfected w | altReport 20120103; delivered 20090316; fixedDate 20090310 | 출입국 88의2②(2003.3.6 시행) | 맞음(거소신고 부분은 확인 못 함) |
| 2015다254224-1 | 증명 | AltPerfected w | altReport 20090310; rivalDate 20130410 | 출입국 88의2②(2003.3.6 시행) | 맞음(거소신고 부분은 확인 못 함) |
| 2015다254507-1 | 증명 | AltPerfected w | 판결문: 거소이전신고 2013-09-30 | 출입국 88의2②(2003.3.6 시행) | 맞음(거소신고 부분은 확인 못 함) |
| 2016다248431-1 | 증명 | OppDefeated w | delivered 20080808; demandCutoff 20131211; fixedDate 20080808; registered 20080808; rivalDate 20140508; seniorDate 20120601 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2016다255361-3 | 부분 | LeaseCovered w ∧ Perfected w ∧ refDate w | rivalDate 20120330 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2017다212194-1 | 증명 | Priority w | delivered 20120717; fixedDate 20120716; registered 20120716; rivalDate 20120802 | 3조의2(4188, 1989.12.30) | 맞음 |
| 2017다48300-1 | 부분 | rival ≠ .secured → SmallTenant w | 판결문: 사건 날짜 없음 | 8조·시행령 소액 구간(11441~33254) | 시점 없음 |
| 2018다201610-1 | 부분 | Housing w | 판결문: 사건 날짜 없음 | 주임법 3조(3379, 1981.3.5) | 시점 없음 |
| 2018다44879-1 | 증명 | Opposable w ∧ lessorAuthorized ∧ Noticed | delivered 20140127; regPublic 20140127; registered 20140127; rivalDate 20170217; seniorDate 20140408 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2020다276914-1 | 증명 | OppDefeated w | fixedDate 20160414; lostDate 20180820; registered 20160414; rivalDate 20190524 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2020다38952-1 | 부분 | ¬ Sham w | 판결문: 점유 2012-03-06, 계약 2015-08-27 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2020다38952-2 | 부분 | LeaseCovered w ∧ ∃ x : Nat, delivered =  | 판결문: 점유 2012-03-06, 계약 2015-08-27 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2021다210720-1 | 증명 | Opposable w | delivered 20111231; rivalDate 20180101 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2021다238650-1 | 부분 | LeaseCovered w ∧ Perfected w | lostDate 20190718 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2021다251929-1 | 부분 | leased = true ∧ RequisitesBy w 20150430 | delivered 20150430; fixedDate 20150430; registered 20150430 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2022다246610-1 | 부분 | LeaseCovered w ∧ rival = .auctionBuyer | 판결문: 사건 날짜 없음 | 주임법 3조(3379, 1981.3.5) | 시점 없음 |
| 2022다255126-1 | 부분 | Housing w | 판결문: 사건 날짜 없음 | 주임법 3조(3379, 1981.3.5) | 시점 없음 |
| 2023다201218-1 | 증명 | Opposable w ∧ lessorAuthorized | delivered 20180302; fixedDate 20180302; registered 20180302; rivalDate 20190405 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2024다268508-1 | 증명 | OppDefeated w | regPublic 20200114; registered 20180402; rivalDate 20200114 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 2025다211354-1 | 부분 | LeaseCovered w ∧ refDate w = some 201510 | rivalDate 20151013 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 83다카116-1 | 증명 | ¬ Opposable w | registered 19810502; seniorDate 19810221 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 86다카1852-1 | 부분 | leased = true ∧ refDate w = some 1982012 | seniorDate 19820121 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 86다카466-2 | 증명 | ¬ SmallPriority w | rivalDate 19830909 | 8조·시행령 소액 구간(11441~33254) | 맞음(시행일·금액 표 대조, 지역 구분은 대조 안 함) |
| 87다카2509-1 | 부분 | LeaseCovered w ∧ ¬ NoTitle w | 판결문: 사건 날짜 없음 | 주임법 3조(3379, 1981.3.5) | 시점 없음 |
| 87다카3093-1 | 증명 | Perfected w | registered 19811217 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 88다카143-1 | 부분 | LeaseCovered w ∧ Perfected w | registered 19840418 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 89다카18648-1 | 증명 | OppDefeated w ∧ ¬ denialBarred | delivered 19841025; regPublic 19841214; registered 19841101; seniorDate 19841214 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 92다30597-1 | 증명 | ¬ Priority w | delivered 19890319; fixedDate 19900710; rivalDate 19890515 | 3조의2(4188, 1989.12.30) | 맞음 |
| 94다3155-1 | 부분 | LeaseCovered w ∧ rival = .transferee | rivalDate 19910729 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 94마2134-2 | 증명 | ¬ Opposable w | 판결문: 전입 1991-06-08~1994-01-01 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 94마2134-3 | 증명 | Perfected w | registered 19910608 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 95다32037-1 | 부분 | LeaseCovered w ∧ lessor = .nonOwner ∧ Pe | delivered 19931212; fixedDate 19931215; registered 19931222 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 95다46104-1 | 부분 | ∀ r : Nat, NoNoticeBefore w r | 판결문: 사건 날짜 없음 | 주임법 3조(3379, 1981.3.5) | 시점 없음 |
| 95다48421-1 | 부분 | rival = .transferee ∧ ∀ r : Nat, NoNotic | 판결문: 사건 날짜 없음 | 주임법 3조(3379, 1981.3.5) | 시점 없음 |
| 95다55474-1 | 부분 | ∀ r : Nat, NoNoticeBefore w r | delivered 19921014; registered 19921014 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 96다53628-1 | 부분 | LeaseCovered w ∧ Perfected w | 판결문: 사건 날짜 없음 | 주임법 3조(3379, 1981.3.5) | 시점 없음 |
| 96다53628-2 | 부분 | LeaseCovered w ∧ Perfected w | 판결문: 사건 날짜 없음 | 주임법 3조(3379, 1981.3.5) | 시점 없음 |
| 97다11195-1 | 부분 | leased = true ∧ Perfected w | delivered 19940711; registered 19940711 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 97다22393-1 | 증명 | ¬ Priority w | delivered 19940916; fixedDate 19940916; registered 19940916; rivalDate 19940916 | 3조의2(4188, 1989.12.30) | 맞음 |
| 97다28407-1 | 부분 | (∃ s : Nat, seniorDate = some s ∧ Effect | 판결문: 사건 날짜 없음 | 주임법 3조(3379, 1981.3.5) | 시점 없음 |
| 97다28650-1 | 증명 | Priority w ∧ leaseOver | delivered 19941116; fixedDate 19941128; registered 19941116; rivalDate 19950109 | 3조의2(4188, 1989.12.30) | 맞음 |
| 97다43468-1 | 증명 | ¬ Priority w | registered 19960227; rivalDate 19951216 | 3조의2(4188, 1989.12.30) | 맞음 |
| 98다26002-1 | 증명 | ¬ Priority w | delivered 19951119; fixedDate 19951127; registered 19951127; rivalDate 19951127 | 3조의2(4188, 1989.12.30) | 맞음 |
| 98다34584-1 | 증명 | Priority w | delivered 19950605; fixedDate 19950605; registered 19950614; rivalDate 19951013 | 3조의2(4188, 1989.12.30) | 맞음 |
| 98다46938-1 | 증명 | ¬ Priority w | registered 19960924; rivalDate 19960924 | 3조의2(4188, 1989.12.30) | 맞음 |
| 98다49753-1 | 부분 | leased = true ∧ Housing w | delivered 19960331 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 99다15597-1 | 증명 | PriDefeated w | fixedDate 19941101; regPublic 19950523; rivalDate 19950523 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 99다4207-1 | 부분 | ∀ r : Nat, NoNoticeBefore w r | 판결문: 강제경매신청 1997-02-19 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 99다4207-2 | 부분 | ∀ r : Nat, NoNoticeBefore w r | 판결문: 강제경매신청 1997-02-19 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 99다44762-1 | 부분 | refDate w = some 19951006 ∧ (∃ y : Nat,  | regPublic 19950823; registered 19950823; seniorDate 19951006 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 99다51197-2 | 증명 | ¬ Opposable w | fixedDate 19970519; registered 19960501; rivalDate 19950511 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 99다59306-1 | 증명 | OppDefeated w ∧ ¬ denialBarred | regPublic 19960507; rivalDate 19971119; seniorDate 19960507 | 주임법 3조(3379, 1981.3.5) | 맞음 |
| 99다9981-1 | 부분 | refDate w = some 19960828 ∧ ∃ y : Nat, r | registered 19960827; seniorDate 19960828 | 주임법 3조(3379, 1981.3.5) | 맞음 |

### pit96

| 쟁점 | 종류 | 목표 | 기준 시점 | 조문 판 | 판정 |
|---|---|---|---|---|---|
| 2000두10397-1 | 부분 | ¬ EraB w ∧ ¬ EraD w ∧ ¬ unfairMeans | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 2000두307-1 | 부분 | EraC w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 2000두307-2 | 부분 | EraC w ∧ ¬ unfairMeans | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 2000두3443-1 | 증명 | Lawful w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 2000두3443-2 | 증명 | ¬ CeilingExceeded w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 2000두5944-2 | 부분 | StdEra w ∧ ¬ PublicGround w ∧ prelim ≠ . | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 2001두5026-1 | 증명 | Unlawful w | 판결문: 대금 청산 1998-04-18 | 소득세법 4803·시행령 14860까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 2003두10350-1 | 부분 | EraD w | transferDate 20000306 | 소득세법 6051·시행령 16556까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 2005두12640-2 | 부분 | EraD w ∧ Found w | assessDate 20030621; transferDate 20001215 | 소득세법 6051·시행령 16556까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 2006두16182-1 | 증명 | Lawful w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 2006두7171-1 | 부분 | DealKind w ∧ Unclear w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 2007두26520-1 | 부분 | EraD w ∧ FiledActual w | 판결문: 예정신고 2004-01-31 전(양도일 미기재) | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 2009두14088-1 | 부분 | EraD w ∧ DealKind w ∧ FiledActual w | transferDate 20061207 | 소득세법 7837·시행령 19254까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 2009두5237-1 | 부분 | final = .standard → ¬ FilingGround w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 2012두5770-1 | 부분 | NewActualEra w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 2013두9618-1 | 부분 | StdEra w ∧ DealKind w | transferDate 20061229 | 소득세법 7837·시행령 19254까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 80누371-1 | 증명 | Unlawful w | transferDate 19770520 | 소득세법 2705·시행령 9698 전까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 80누616-2 | 부분 | OldStandardGround w | transferDate 19750523 | 소득세법 2705·시행령 9698 전까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 82누527-2 | 부분 | OldActualEra w ∧ Law1975 w ∧ NoFiling w | transferDate 19790101,19791231 | 소득세법 2705·시행령 9698 전까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 83누106-1 | 부분 | OldActualEra w ∧ Unclear w | transferDate 19790101,19801231 | 소득세법 2705·시행령 9698 전까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 83누390-1 | 부분 | OldActualEra w ∧ Law1975 w ∧ NoFiling w | transferDate 19790912 | 소득세법 2705·시행령 9698 전까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 83누693-1 | 부분 | OldActualEra w ∧ NoFiling w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 84누244-1 | 증명 | Unlawful w | acqDate 19690602; transferDate 19800929 | 소득세법 2705·시행령 9698까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 84누356-1 | 부분 | OldActualEra w ∧ Found w | transferDate 19790101,19791231 | 소득세법 2705·시행령 9698 전까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 84누395-1 | 증명 | Unlawful w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 84누402-1 | 부분 | OldActualEra w ∧ Law1975 w | 판결문: 증여취득 1977-03-10 뒤 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 84누407-1 | 부분 | OldActualEra w ∧ Law1975 w ∧ ∃ a, acqPri | 판결문: 교환 1980-08-30, 이전등기 1980-09 | 소득세법 2705·시행령 9698까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 84누410-1 | 증명 | Unlawful w | transferDate 19820104 | 소득세법 3271·시행령 9698까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 85누332-2 | 부분 | OldActualEra w ∧ NoFiling w ∧ ∃ p, trans | transferDate 19820506 | 소득세법 3271·시행령 9698까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 85누350-1 | 증명 | Unlawful w | transferDate 19800101,19801231 | 소득세법 2705·시행령 9698까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 85누438-1 | 부분 | StdEra w ∧ Found w ∧ DecLacks w 12767 19 | transferDate 19831001,19831231 | 소득세법 3576·시행령 9698까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 85누5-1 | 부분 | OldActualEra w ∧ ∃ a, acqPrice = some a | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 85누92-1 | 증명 | Lawful w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 86누321-1 | 증명 | Unlawful w | transferDate 19790711 | 소득세법 2705·시행령 9698 전까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 86누399-2 | 부분 | OldActualEra w ∧ Found w | transferDate 19750210 | 소득세법 2705·시행령 9698 전까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 86누46-1 | 부분 | OldActualEra w ∧ Found w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 86누484-1 | 부분 | StdEra w | 판결문: 예정신고 1983-03-31 전 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 86누487-2 | 증명 | Unlawful w | acqDate 19750915; assessDate 19850214; transferDate 19810611 | 소득세법 3271·시행령 9698까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 86누568-1 | 증명 | Unlawful w | acqDate 19680603; transferDate 19800408 | 소득세법 2705·시행령 9698까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 86누639-1 | 부분 | ¬ PublicConfirmed w → ¬ DealKind w | transferDate 19831226 | 소득세법 3576·시행령 9698까지의 개정 | 확인 못 함(1987-01-26 시점과 1년 요건을 정한 국세청훈령 980호 원문이 저장소에 없음(시행령 위임 조항까지만 확인)) |
| 86누752-1 | 증명 | Unlawful w | acqDate 19820411; assessDate 19850322; transferDate 19840223 | 소득세법 3576·시행령 9698까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 87누713-2 | 부분 | FilingGround w → DecHas w 14083 19940101 | 판결문: 취득 1974-12-31 전 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 87누757-1 | 부분 | EraB w → DecLacks w 14083 19940101 → Law | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 87누767-1 | 부분 | Dec1996Off w → (∃ a, acqPrice = some a)  | acqDate 19820904; transferDate 19831228 | 소득세법 3576·시행령 9698까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 87누87-1 | 부분 | Dec1996Off w → Unlawful w | acqDate 19821227; transferDate 19830414 | 소득세법 3576·시행령 9698까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 88누10619-1 | 부분 | Dec1996Off w → StdEra w ∧ FilingGround w | transferDate 19830101,19831231 | 소득세법 3576·시행령 9698까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 88누11032-1 | 부분 | NoFiling w ∧ (docsByFinalDeadline = fals | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 88누12011-1 | 부분 | PublicConfirmed w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 88누2533-1 | 부분 | OneSideFound w ∧ PublicConfirmed w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 88누2908-1 | 부분 | StdEra w ∧ NoFiling w ∧ (docsByFinalDead | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 88누6245-1 | 증명 | ¬ FilingGround w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 88누6559-1 | 증명 | ¬ FilingGround w | transferDate 19850301,19850713 | 소득세법 3576·시행령 9698까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 88누9565-1 | 부분 | StdEra w → assessed = .actual → Unlawful | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 89누1377-1 | 부분 | OldActualEra w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 89누1971-1 | 증명 | Unlawful w | transferDate 19820320 | 소득세법 3271·시행령 9698까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 89누7566-1 | 부분 | StdEra w → Lawful w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 89누7733-1 | 증명 | DealKind w | acqDate 19870822; transferDate 19870925 | 소득세법 3576·시행령 9698까지의 개정 | 확인 못 함(1987-01-26 시점과 1년 요건을 정한 국세청훈령 980호 원문이 저장소에 없음(시행령 위임 조항까지만 확인)) |
| 89누8071-1 | 부분 | StdEra w ∧ (¬ PublicConfirmed w → ¬ Deal | transferDate 19860124 | 소득세법 3576·시행령 9698까지의 개정 | 확인 못 함(1987-01-26 시점과 1년 요건을 정한 국세청훈령 980호 원문이 저장소에 없음(시행령 위임 조항까지만 확인)) |
| 90누103-1 | 증명 | ¬ FilingGround w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 90누10315-1 | 증명 | Lawful w | transferDate 19871223 | 소득세법 3576·시행령 9698까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 90누1663-1 | 부분 | StdEra w ∧ DecLacks w 12767 19890801 ∧ t | transferDate 19870722 | 소득세법 3576·시행령 9698까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 90누2666-2 | 증명 | ¬ FilingGround w | 판결문: 예정신고 1988-05-30 전 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 90누3102-1 | 부분 | EraB w ∧ DecLacks w 12767 19890801 | transferDate 19880101,19881231 | 소득세법 3576·시행령 9698까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 90누3102-2 | 증명 | Lawful w | acqDate 19830101,19861231; transferDate 19850101,19861231 | 소득세법 3576·시행령 9698까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 90누5429-1 | 부분 | StdEra w ∧ FilingGround w | transferDate 19880101,19881231 | 소득세법 3576·시행령 9698까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 90누6781-1 | 부분 | Dec1996Off w ∧ DecLacks w 12767 19890801 | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 90누7142-1 | 증명 | Lawful w | acqDate 19780418; transferDate 19870403 | 소득세법 3576·시행령 9698까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 90누8558-1 | 부분 | DealKind w → PublicConfirmed w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 90누8558-2 | 증명 | ¬ FilingGround w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 90누9278-1 | 부분 | EraB w ∧ DecLacks w 12767 19890801 | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 90누9810-1 | 증명 | DealKind w | acqDate 19870619; transferDate 19871205 | 소득세법 3576·시행령 9698까지의 개정 | 확인 못 함(1987-01-26 시점과 1년 요건을 정한 국세청훈령 980호 원문이 저장소에 없음(시행령 위임 조항까지만 확인)) |
| 91누4287-1 | 부분 | EraB w ∧ DecLacks w 14083 19940101 ∧ NoF | assessDate 19900117,19900518; transferDate 19890404 | 소득세법 3576·시행령 9698까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 91누4393-1 | 증명 | ¬ FilingGround w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 91누4829-1 | 부분 | EraB w ∧ DecHas w 12767 19890801 ∧ ¬ Wit | acqDate 19870923,19880915; transferDate 19890928 | 소득세법 3576·시행령 12767까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 91누7668-1 | 증명 | ¬ DealGround w | transferDate 19870629 | 소득세법 3576·시행령 9698까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 92누11282-1 | 부분 | StdEra w ∧ DecHas w 12767 19890801 | transferDate 19890927 | 소득세법 3576·시행령 12767까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 92누15352-1 | 증명 | Lawful w | transferDate 19891101,19900531 | 소득세법 3576·시행령 12767까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 92누15352-2 | 증명 | ¬ CeilingExceeded w | 판결문: 양도 1989-11-01 | 소득세법 3576·시행령 12767까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 92누18498-1 | 부분 | StdEra w ∧ NoFiling w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 92누4710-1 | 증명 | Lawful w | transferDate 19870813 | 소득세법 3576·시행령 9698까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 92누4710-2 | 증명 | Lawful w | transferDate 19870813 | 소득세법 3576·시행령 9698까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 92누619-1 | 부분 | StdEra w ∧ DealExcluded w | acqDate 19850110; transferDate 19900306 | 소득세법 3576·시행령 12767까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 92누7290-1 | 부분 | DealKind w ∧ ¬ FilingGround w | acqDate 19880724; transferDate 19890712 | 소득세법 3576·시행령 9698까지의 개정 | 확인 못 함(1987-01-26 시점과 1년 요건을 정한 국세청훈령 980호 원문이 저장소에 없음(시행령 위임 조항까지만 확인)) |
| 92누7818-1 | 부분 | WithinYear w ∧ ¬ DealExcluded w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 92누7887-3 | 증명 | ¬ FilingGround w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 93누15090-1 | 부분 | StdEra w ∧ ¬ PublicGround w ∧ DealKind w | transferDate 19890801,19891231 | 소득세법 3576·시행령 12767까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 93누18884-1 | 부분 | StdEra w ∧ ¬ PublicGround w ∧ NoFiling w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 93누18884-2 | 부분 | StdEra w ∧ ¬ PublicGround w ∧ NoFiling w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 93누2360-1 | 증명 | ¬ FilingGround w | transferDate 19890315 | 소득세법 3576·시행령 9698까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 93누23930-1 | 증명 | Unlawful w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 93누23930-2 | 부분 | OneSideFound w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 93누5857-1 | 부분 | largeScale → Lawful w | acqDate 19890517; transferDate 19900101,19901231 | 소득세법 3576·시행령 12767까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 93누845-1 | 부분 | EraB w ∧ DecLacks w 12767 19890801 | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 93누852-1 | 부분 | StdEra w ∧ ¬ PublicGround w ∧ (¬ FilingG | assessDate 19900618; transferDate 19890825,19891231 | 소득세법 3576·시행령 12767까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 94누1142-1 | 부분 | StdEra w ∧ DealExcluded w | acqDate 19780418; transferDate 19900930 | 소득세법 3576·시행령 12767까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 94누6840-3 | 부분 | Dec1996Off w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 94누9993-1 | 부분 | EraB w ∧ DecHas w 12767 19890801 | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 94누9993-2 | 부분 | EraB w ∧ ¬ DealExcluded w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 95누17960-3 | 부분 | StdEra w ∧ NoFiling w | acqDate 19910405; transferDate 19920929 | 소득세법 4281·시행령 12767까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 95누18567-1 | 부분 | EraB w ∧ DealKind w | acqDate 19880902; transferDate 19880925 | 소득세법 3576·시행령 9698까지의 개정 | 확인 못 함(1987-01-26 시점과 1년 요건을 정한 국세청훈령 980호 원문이 저장소에 없음(시행령 위임 조항까지만 확인)) |
| 95누3183-1 | 부분 | assessed = .standard ∧ EraB w ∧ DecLacks | acqDate 19880216; transferDate 19890208 | 소득세법 3576·시행령 9698까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 95누6090-1 | 증명 | ¬ FilingGround w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 96누10072-1 | 부분 | EraB w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 96누341-1 | 증명 | ¬ DealGround w | acqDate 19880101,19881231; assessDate 19940727; transferDate 19890211 | 소득세법 3576·시행령 9698까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 96누5810-3 | 증명 | Lawful w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 96누6578-3 | 부분 | StdEra w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 96누860-2 | 부분 | EraB w ∧ ¬ PublicGround w ∧ ∀ g, standar | transferDate 19910101,19911231 | 소득세법 4281·시행령 12767까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 97누10895-3 | 부분 | EraB w ∧ DecHas w 14083 19940101 ∧ ¬ Pub | acqDate 19891018; transferDate 19941226 | 소득세법 4281·시행령 14083까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 97누14187-1 | 부분 | StdEra w ∧ ¬ FilingGround w ∧ ¬ PublicGr | transferDate 19921105 | 소득세법 4281·시행령 12767까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 97누16190-2 | 부분 | EraB w ∧ NoFiling w ∧ Found w ∧ ¬ Public | assessDate 19940416; transferDate 19920411 | 소득세법 4281·시행령 12767까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 97누2771-1 | 증명 | Lawful w | acqDate 19850115; transferDate 19921002 | 소득세법 4281·시행령 12767까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 97누6629-1 | 증명 | Lawful w | assessDate 19960916; transferDate 19920101,19921231 | 소득세법 4281·시행령 12767까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 98두1123-3 | 부분 | StdEra w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 98두16088-1 | 부분 | EraC w | 판결문: 양도일 미기재, 양도소득금액 결정은 1996-01-01 뒤 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 98두19841-1 | 증명 | ¬ CeilingExceeded w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 98두19841-2 | 부분 | StdEra w | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 98두2461-1 | 부분 | StdEra w ∧ DealExcluded w | transferDate 19910727,19911231 | 소득세법 4281·시행령 12767까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 98두3532-1 | 증명 | ¬ FilingGround w | 판결문: 1991년 대금 완납(취득) | 소득세법·시행령 양도일 관문 | 시점 없음 |
| 98두5811-2 | 부분 | EraC w ∧ ¬ largeScale | assessDate 19960516; transferDate 19890529,19901108 | 소득세법 3576·시행령 9698까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 98두8827-1 | 증명 | Lawful w | assessDate 19950816; transferDate 19940210,19940303 | 소득세법 4281·시행령 14083까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 98두8834-1 | 부분 | StdEra w ∧ DealExcluded w | transferDate 19940420,19940503 | 소득세법 4281·시행령 14083까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 98두908-1 | 부분 | NoFiling w ∧ ¬ FiledActual w ∧ ¬ Effecti | 판결문: 양도 1992-08-05(원고 주장을 법원이 전제) | 소득세법 4281·시행령 12767까지의 개정 | 맞음(부칙 적용례·관문 날짜·수치 대조(수치 대조표)) |
| 99두7227-1 | 부분 | Dec1996Off w ∧ LawLacks w 6051 20000101 | 판결문: 사건 날짜 없음 | 소득세법·시행령 양도일 관문 | 시점 없음 |

### traffic3

| 쟁점 | 종류 | 목표 | 기준 시점 | 조문 판 | 판정 |
|---|---|---|---|---|---|
| 2001도2939-1 | 증명 | RaisedGroundsFail w | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 2001도4283-1 | 증명 | Consented w | 판결문: 합의 2000-05-29 전 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 2003도1895-1 | 증명 | RaisedGroundsFail w | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 2003도1895-2 | 증명 | RaisedGroundsFail w | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 2003도3529-1 | 부분 | PedProtected w | accidentDate 20020508 | 교특법 5157호 판(제3·4조) | 맞음 |
| 2004도4693-1 | 증명 | Barred w | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 2007도828-2 | 부분 | charge = .injury ∧ lawHas w 4548 ∧ victi | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 2007도9598-1 | 부분 | pedOnCrosswalk = true ∧ pedLight ≠ .red | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 2008도2092-1 | 증명 | ¬ Insured w | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 2009도12671-1 | 증명 | Excluded3 w | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 2009도8222-1 | 증명 | Excluded3 w | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 2010도3436-1 | 증명 | Barred w | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 2011도17117-1 | 증명 | Excluded3 w | accidentDate 20110521 | 교특법 10575호 판(제3·4조) | 맞음 |
| 2011도3970-1 | 증명 | RaisedGroundsFail w | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 2011도6273-1 | 증명 | ¬ Insured w | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 2012도11431-1 | 부분 | Insured w ∧ charge = .injury | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 2012도568-1 | 증명 | ¬ Consented w | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 2013도10958-1 | 증명 | RaisedGroundsFail w | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 2014도3235-1 | 부분 | ¬ GroundMet w (.clause .expressway) | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 2015도3107-1 | 증명 | RaisedGroundsFail w | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 2016도17442-1 | 부분 | charge = .injury ∧ pedLight ≠ .red ∧ fai | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 2016도18941-1 | 증명 | RaisedGroundsFail w | accidentDate 20150615 | 교특법 10575호 판(제3·4조) | 맞음 |
| 2016도21034-1 | 부분 | accusedDrove = true ∧ ByTraffic w ∧ Insu | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 2016도21034-2 | 증명 | Prosecutable w | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 2017도9392-1 | 증명 | AnyClauseAct w | accidentDate 20160514 | 교특법 10575호 판(제3·4조) | 맞음 |
| 2020도17724-1 | 증명 | Excluded3 w | accidentDate 20200204 | 교특법 14277호 판(제3·4조) | 맞음 |
| 2020도8675-1 | 증명 | AnyClauseAct w | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 2021도11126-1 | 증명 | ¬ Consented w | accidentDate 20181119 | 교특법 14277호 판(제3·4조) | 맞음 |
| 2022도12175-1 | 증명 | Barred w | 판결문: 사고(운전) 2021-07-09 | 교특법 14277호 판(제3·4조) | 맞음 |
| 2024도15542-1 | 부분 | Covered w ∧ RaisedFail4 w | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 2024도16742-1 | 증명 | Excluded3 w | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 2025도1049-2 | 증명 | Barred w | accidentDate 20220722 | 교특법 14277호 판(제3·4조) | 맞음 |
| 2025도14445-1 | 증명 | Excluded3 w | accidentDate 20230627 | 교특법 14277호 판(제3·4조) | 맞음 |
| 83도1052-1 | 증명 | ¬ Consented w | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 83도3006-4 | 부분 | Covered w | accidentDate 19830105 | 교특법 3490호 판(제3·4조) | 맞음 |
| 84도182-1 | 증명 | RaisedGroundsFail w | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 84도2208-1 | 부분 | Covered w | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 84도2923-1 | 증명 | RaisedGroundsFail w | accidentDate 19831109 | 교특법 3490호 판(제3·4조) | 맞음 |
| 84도473-1 | 증명 | ¬ Consented w | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 85도384-1 | 증명 | RaisedGroundsFail w | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 87도2171-1 | 증명 | AnyClauseAct w | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 87도2173-1 | 부분 | keptAcross = false → RaisedGroundsFail w | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 88도2010-1 | 부분 | keptAcross = false → RaisedGroundsFail w | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 90도2420-1 | 증명 | RaisedGroundsFail w | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 91도2674-2 | 부분 | ∀ gs, raised = some gs → Ground.clause . | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 93도1118-1 | 증명 | RaisedGroundsFail w | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 95도1928-1 | 증명 | AnyClauseAct w | 판결문: 일반사면 1995-12-02 전 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 98도832-1 | 증명 | AnyClauseAct w | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 98도832-2 | 증명 | Barred w | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |
| 99도3716-1 | 증명 | RaisedGroundsFail w | 판결문: 사건 날짜 없음 | 교특법 3·4조(3490, 1982.1.1) | 시점 없음 |

### wage36

| 쟁점 | 종류 | 목표 | 기준 시점 | 조문 판 | 판정 |
|---|---|---|---|---|---|
| 2002도3666-1 | 증명 | Exempt w | 판결문: 사건 날짜 없음 | 근기법 금품청산 14일 | 시점 없음 |
| 2002도5044-1 | 증명 | Exempt w | authLost 19991004; endDate 19990930 | 근기법 5309호 판 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 2002도5721-1 | 증명 | Employer w | endDate 20000203 | 근기법 5309호 판 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 2002도649-1 | 증명 | Employer w | 판결문: 사건 날짜 없음 | 근기법 금품청산 14일 | 시점 없음 |
| 2005도157-1 | 부분 | Employer w ∧ Terminated w ∧ impossible | 판결문: 대표 취임 2002-12-27, 휴업 2003-03-12(체불 기간) | 근기법 5309호 판 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 2005도4462-1 | 증명 | Exempt w | 판결문: 퇴직 2003-12-11 | 근기법 5309호 판 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 2005도8364-2 | 부분 | ¬ Employer w | endDate 20020711 | 근기법 5309호 판 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 2005도9230-1 | 부분 | Terminated w ∧ ¬ Excused w | 판결문: 2003-02경부터 권고사직 | 근기법 5309호 판 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 2006도300-1 | 증명 | Employer w | 판결문: 사건 날짜 없음 | 근기법 금품청산 14일 | 시점 없음 |
| 2006도7329-1 | 증명 | ¬ Offense w | 판결문: 사건 날짜 없음 | 근기법 금품청산 14일 | 시점 없음 |
| 2006도7329-2 | 증명 | Exempt w | 판결문: 사건 날짜 없음 | 근기법 금품청산 14일 | 시점 없음 |
| 2007도1539-1 | 증명 | Exempt w | 판결문: 미지급 상여금 2004-07~2005 | 근기법 5309호 판 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 2007도1807-1 | 증명 | ¬ Offense w | 판결문: 사건 날짜 없음 | 근기법 금품청산 14일 | 시점 없음 |
| 2007도3436-1 | 부분 | NonPayment w | 판결문: 사건 날짜 없음 | 근기법 금품청산 14일 | 시점 없음 |
| 2007도4171-1 | 부분 | Terminated w ∧ Employer w ∧ ¬ NoIntent w | 판결문: 퇴직 2005-10-01 | 근기법 7465호 판 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 2007도97-1 | 증명 | Exempt w | 판결문: 사건 날짜 없음 | 근기법 금품청산 14일 | 시점 없음 |
| 2009도2357-1 | 증명 | Terminated w | endDate 20070822 | 근기법 8372호 판; 퇴직급여법 7379 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 2009도2357-2 | 부분 | Terminated w ∧ owed | endDate 20070822 | 근기법 8372호 판; 퇴직급여법 7379 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 2009도2357-3 | 증명 | ¬ Offense w | 판결문: 근로관계 종료 2007-08-22 | 근기법 8372호 판; 퇴직급여법 7379 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 2009도7722-2 | 증명 | Exempt w | authLost 20080418; endDate 20080405 | 근기법 8372호 판; 퇴직급여법 7379 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 2009도7908-1 | 증명 | ¬ Offense w | 판결문: 면직 2006-12-27 | 근기법 7465호 판; 퇴직급여법 7379 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 2009도8248-1 | 증명 | Exempt w | 판결문: 퇴직 2006-05-31~09-12 | 근기법 7465호 판; 퇴직급여법 7379 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 2010도14693-1 | 증명 | Exempt w | 판결문: 퇴직 2008-09-14 | 근기법 8372호 판; 퇴직급여법 7379 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 2011도10539-1 | 부분 | Employer w ∧ ¬ Excused w | 판결문: 퇴사 2008-12경 | 근기법 8372호 판; 퇴직급여법 7379 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 2011도3015-1 | 부분 | worker ∧ Terminated w ∧ NonPayment w ∧ ¬ | 판결문: 퇴직 2006-07-18 | 근기법 7465호 판; 퇴직급여법 7379 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 2014도15915-1 | 증명 | ¬ Offense w | 판결문: 공사·임금 2012~2013 | 근기법 8372호 판; 퇴직급여법 7379 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 2015도13909-2 | 증명 | Exempt w | 판결문: 퇴직 2012-10-31 | 근기법 8372호 판; 퇴직급여법 7379 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 2015도15317-1 | 증명 | ¬ Offense w | 판결문: 퇴직 2013-04-17 | 근기법 8372호 판; 퇴직급여법 7379 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 2015도15317-2 | 증명 | ¬ Offense w | 판결문: 퇴직 2013-04-17 | 근기법 8372호 판; 퇴직급여법 7379 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 2018도2720-1 | 증명 | Exempt w | 판결문: 사건 날짜 없음 | 근기법 금품청산 14일 | 시점 없음 |
| 2020노1052-1 | 증명 | Offense w ∧ ¬ NoIntent w | endDate 20180627 | 근기법 8372호 판; 퇴직급여법 7379 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 2020노1052-2 | 증명 | Offense w ∧ ¬ NoIntent w | endDate 20180627 | 근기법 8372호 판; 퇴직급여법 7379 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 2020도10392-1 | 증명 | Employer w | 판결문: 사건 날짜 없음 | 근기법 금품청산 14일 | 시점 없음 |
| 2022도2188-1 | 부분 | worker ∧ Terminated w ∧ owed | 판결문: 퇴직 2020-05-31 | 근기법 8372호 판; 퇴직급여법 7379 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 2022도742-1 | 부분 | worker ∧ Employer w ∧ Terminated w ∧ Non | endDate 20180627 | 근기법 8372호 판; 퇴직급여법 7379 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 2022도742-2 | 증명 | Exempt w | endDate 20180627 | 근기법 8372호 판; 퇴직급여법 7379 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 2023도188-1 | 증명 | Terminated w ∧ NonPayment w ∧ ¬ Extended | endDate 20210528; extAgreedOn 20210528; unpaidThrough 20210616 | 근기법 8372호 판; 퇴직급여법 7379 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 2024도20470-1 | 증명 | Employer w | 판결문: 사건 날짜 없음 | 근기법 금품청산 14일 | 시점 없음 |
| 83도1850-1 | 증명 | Employer w | 판결문: 사건 날짜 없음 | 근기법 금품청산 14일 | 시점 없음 |
| 86도830-1 | 증명 | Exempt w | 판결문: 사건 날짜 없음 | 근기법 금품청산 14일 | 시점 없음 |
| 89도1191-1 | 증명 | ¬ Offense w | 판결문: 1986-12~1987 대리점 운영 | 근기법 3349호 판 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 94도1477-1 | 증명 | Exempt w | 판결문: 정리절차 개시 1992-09-28, 사임 1993-07-01 | 근기법 3349호 판 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 94도1477-2 | 증명 | Exempt w | 판결문: 정리절차 개시 1992-09-28, 사임 1993-07-01 | 근기법 3349호 판 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 94도1724-1 | 증명 | Exempt w | endDate 19911202 | 근기법 3349호 판 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 94도1724-2 | 부분 | Employer w ∧ Terminated w ∧ NonPayment w | 판결문: 퇴직 1991-04-29~12-02 | 근기법 3349호 판 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 96도133-1 | 부분 | Employer w ∧ NonPayment w ∧ ¬ Excused w | 판결문: 사건 날짜 없음 | 근기법 금품청산 14일 | 시점 없음 |
| 97도1091-1 | 증명 | Terminated w ∧ NonPayment w ∧ ¬ Extended | endDate 19950215 | 근기법 3349호 판 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |
| 97도813-1 | 증명 | Employer w | 판결문: 1992-07 사임등기, 부도 1995-06-21 | 근기법 3349호 판 | 맞음(14일과 당시 벌칙 조항 대조(수치 대조표)) |

### lux13

| 쟁점 | 종류 | 목표 | 기준 시점 | 조문 판 | 판정 |
|---|---|---|---|---|---|
| 2003두2847-1 | 부분 | Attached w ∧ PropLandOk w | 판결문: 사건 날짜 없음 | 지방세법령의 날짜 관문 없는 요건(또는 FloorOver 등 면적 술어) | 시점 없음 |
| 2005두197-1 | 증명 | ¬ DanceVenue w | 판결문: 사건 날짜 없음 | 지방세법령의 날짜 관문 없는 요건(또는 FloorOver 등 면적 술어) | 시점 없음 |
| 2007두10303-1 | 부분 | Used w ∧ PropLandOk w | 판결문: 사건 날짜 없음 | 지방세법령의 날짜 관문 없는 요건(또는 FloorOver 등 면적 술어) | 시점 없음 |
| 2009두23938-1 | 증명 | Excepted w | 판결문: 취득 2005-07-11 | 2009두23938 법리(8835 전) | 맞음 |
| 2011두25142-1 | 증명 | Heavy w | 판결문: 사건 날짜 없음 | 지방세법령의 날짜 관문 없는 요건(또는 FloorOver 등 면적 술어) | 시점 없음 |
| 2012두9192-2 | 부분 | LawV w 4128 99999 19900101 99991231 ∧ La | 판결문: 사건 날짜 없음 | 지방세법령의 날짜 관문 없는 요건(또는 FloorOver 등 면적 술어) | 시점 없음 |
| 2014두12529-1 | 부분 | VillaInForce w ∧ Attached w ∧ PropLandOk | date 20090618 | 시행령 12783 별장 | 맞음 |
| 2017두56681-1 | 증명 | Excepted w | date 20160419 | 8835 단서·2017두56681 법리 | 맞음 |
| 2017두56681-2 | 증명 | Excepted w | date 20160601 | 8835 단서·2017두56681 법리 | 맞음 |
| 81누118-1 | 부분 | Attached w ∧ residedIn = false ∧ leisure | 판결문: 별장 과세 1978년 이후 거주 상황 | 지방세법령의 날짜 관문 없는 요건(또는 FloorOver 등 면적 술어) | 맞음 |
| 83누32-1 | 부분 | dwelling = true ∧ FloorOver w (pyeongT 1 | 판결문: 취득 1975-07-23, 1979-06-07, 1980 증축 | 지방세법령의 날짜 관문 없는 요건(또는 FloorOver 등 면적 술어) | 맞음 |
| 83누568-1 | 부분 | dwelling = true ∧ FloorOver w (pyeongT 1 | 판결문: 사건 날짜 없음 | 지방세법령의 날짜 관문 없는 요건(또는 FloorOver 등 면적 술어) | 시점 없음 |
| 84누263-1 | 증명 | HouseAreaMet w | date 19820610 | 시행령 9702 | 맞음 |
| 85누10-2 | 부분 | VenueListed w ∧ Used w ∧ tax = .acquisit | date 19820701; priorAcq 19810525 | 시행규칙 78조의4 7호(322~414 전) | 맞음 |
| 85누263-1 | 부분 | inSubstance → Heavy w | date 19830516 | 시행규칙 78조의4(~499 전)·46조의2(499) | 맞음 |
| 85누68-1 | 증명 | ¬ Heavy w | 판결문: 사건 날짜 없음 | 지방세법령의 날짜 관문 없는 요건(또는 FloorOver 등 면적 술어) | 시점 없음 |
| 85누732-1 | 증명 | HouseAreaMet w | date 19840601 | 시행령 9702 | 맞음 |
| 86누271-1 | 부분 | Used w | 판결문: 고급오락장 사용 1982-04-24부터 | 지방세법령의 날짜 관문 없는 요건(또는 FloorOver 등 면적 술어) | 맞음 |
| 89누3922-1 | 증명 | Heavy w | 판결문: 영업 1981-08~1984 | 시행규칙 78조의4(~499 전)·46조의2(499) | 맞음 |
| 89누3922-2 | 증명 | Heavy w | 판결문: 영업 1981-08~1984 | 시행규칙 78조의4(~499 전)·46조의2(499) | 맞음 |
| 89누5638-1 | 증명 | Heavy w | date 19851026 | 시행령 6667~13033 골프장 | 맞음 |
| 90누4921-1 | 부분 | Excepted w → ∃ d, date = some d ∧ 199401 | 판결문: 사건 날짜 없음 | 지방세법령의 날짜 관문 없는 요건(또는 FloorOver 등 면적 술어) | 시점 없음 |
| 90누7845-1 | 부분 | Excepted w → ∃ d, date = some d ∧ 199401 | 판결문: 사건 날짜 없음 | 지방세법령의 날짜 관문 없는 요건(또는 FloorOver 등 면적 술어) | 시점 없음 |
| 91누11889-1 | 부분 | DanceVenue w | date 19890710 | 시행규칙 78조의4(~499 전)·46조의2(499) | 맞음 |
| 92누12667-1 | 부분 | tax = .acquisition ∧ dwelling = true ∧ H | 판결문: 사건 날짜 없음 | 지방세법령의 날짜 관문 없는 요건(또는 FloorOver 등 면적 술어) | 시점 없음 |
| 92누15154-2 | 부분 | Used w ∧ Attached w | 판결문: 사건 날짜 없음 | 지방세법령의 날짜 관문 없는 요건(또는 FloorOver 등 면적 술어) | 시점 없음 |
| 92누930-1 | 부분 | ¬ Used w | 판결문: 명도·이전등기 1990-05-03경 | 지방세법령의 날짜 관문 없는 요건(또는 FloorOver 등 면적 술어) | 맞음 |
| 93누7013-1 | 증명 | Heavy w | date 19901207 | 시행령 11571 | 맞음 |
| 93누74-1 | 증명 | VenueListed w | date 19901016 | 시행규칙 78조의4(~499 전)·46조의2(499) | 맞음 |
| 93누74-2 | 증명 | Recaptured w | date 19901016; priorAcq 19900830 | 시행규칙 78조의4(~499 전)·46조의2(499) | 맞음 |
| 96누12634-3 | 부분 | DecreeV w 13033 15982 19900601 19990101 | 판결문: 신축 취득 1990-10-12 | 지방세법령의 날짜 관문 없는 요건(또는 FloorOver 등 면적 술어) | 맞음 |
| 96누3258-1 | 증명 | HouseAreaMet w | 판결문: 대금 완납 1994-08-12~10-31 | 시행령 11571 | 맞음 |
| 96누8789-2 | 증명 | Heavy w | 판결문: 잔금 1993-12-21 | 시행령 11571 | 맞음 |
| 96누8789-3 | 증명 | Heavy w | 판결문: 잔금 1993-12-21 | 시행령 11571 | 맞음 |
| 97누7851-1 | 부분 | OldRule w 499 592 19891113 19930910 ∧ ∃  | 판결문: 사건 날짜 없음 | 지방세법령의 날짜 관문 없는 요건(또는 FloorOver 등 면적 술어) | 시점 없음 |
| 97누9154-1 | 증명 | ¬ RoomVenue w | 판결문: 영업 1994-09-01~1995 | 지방세법령의 날짜 관문 없는 요건(또는 FloorOver 등 면적 술어) | 맞음 |
| 99두9919-2 | 증명 | ¬ Heavy w | 판결문: 사건 날짜 없음 | 지방세법령의 날짜 관문 없는 요건(또는 FloorOver 등 면적 술어) | 시점 없음 |

## 부록: a3258802 → 8bdf9661 수정의 독립 검토 (lease3·wage36·tort766)

위 시행일 점검과 별개로 받은 추가 지시의 결과다.

`git diff a3258802 8bdf9661`, PRECEDENT_KR 판결 원문, LEGALIZE_KR 이력을 직접 보았다. 커밋의 설명은 확인할 주장으로만 다뤘다.
읽기만 했고 바뀐 Lean 파일은 컴파일하지 않았다. 사람 검토 전이다.

### 판정 요약

| 항목 | 물음 | 판정 |
|---|---|---|
| 1 | 2003-03-06 조건이 부칙과 맞는가 | 맞음 |
| 1 | 시행 전 신고의 경과 규정이 있는가 | 없음(주장이 맞음) |
| 1 | 시행 전 신고를 규칙에서 통째로 뺀 것이 옳은가 | 애매 |
| 1 | 네 사건의 날짜가 원문에 있는가 | 맞음 |
| 2 | 파기 범위가 2020노1052-1을 덮는가 | 맞음(다만 이유는 고의 일부에만 있다) |
| 2 | 미증명 처리 | 맞음 |
| 2 | 부분 증명 처리 | 애매 |
| 3 | 법원이 권리남용 재항변을 실제로 배척했는가 | 맞음 |
| 3 | 더한 전제가 결론을 그대로 받은 것이 아닌가 | 틀림(그대로 받았다). 판단 전제로 표시는 되어 있다 |

### 1. lease3 `AltPerfected` (66c77aff)

- **부칙: 맞음.** 출입국관리법 6745호(2002-12-05 공포) 부칙은 "공포후 3월이 경과한 날부터 시행" 한 문장이고 시행일자는 2003-03-06이다. 직전 6540호에는 거소·주민등록 갈음 문언의 제88조의2가 없다.
- **재외동포법: 확인한 판에서 맞음.** 6015호(시행 1999-12-03) 제10조 ④는 외국국적동포의 거소신고를 외국인등록·체류지변경신고로 본다. 제9조는 증명서를 갈음할 뿐이다. 12593호 부칙 제2조의 재외국민 거소신고 2016-07-01 실효도 맞다.
  9140·10275·10543·11690호 판에도 있다는 주장은 확인하지 않았다.
- **재외국민: 맞음.** 2015다254507 원문이 명문 규정이 없어 제88조의2 ②를 유추적용한다고 말한다.
- **시행 전 신고: 애매.** 경과 규정은 없다. 규칙은 `20030306 ≤ y`라서 2003-03-06 전에 신고하고 계속 거주한 사람은 시행 뒤에도 `AltPerfected`가 서지 않는다.
  빼는 쪽 근거: 부칙이 소급을 정하지 않았다. 넣는 쪽 근거: 제88조의2 ②는 신고의 효과를 정한 것이라 시행 뒤에는 이미 해 둔 신고에도 미칠 수 있다.
  후자라면 `¬ AltPerfected w`가 틀린 결론을 낸다. 주석은 "정하지 않았다"고 적었으므로 이 술어의 부정을 결론으로 쓰지 않아야 한다.
- **날짜: 맞음.** 원문에 2014다218030의 2007. 7. 19.(가족의 국내거소신고), 2015다14136의 2012. 1. 3.(가족의 외국인등록·체류지 변경신고),
  2015다254224의 2009. 3. 10.(국내거소 신고), 2015다254507의 2013. 9. 30.이 있다.
  2015다254507은 "2013. 9. 30. 인도받은 다음 … 거소이전신고"라서 전제 `20130930 ≤ y`는 문장이 말하는 만큼이다.

### 2. wage36 2020노1052-1 (8eac7f8a)

- **파기 범위: 맞음.** 2022도742의 "파기의 범위"는 근로기준법 위반 부분 전부를 파기하고, 상상적 경합이라 원심판결 전부가 파기된다고 한다.
- **파기 이유의 범위:** 고의가 잘못이라고 한 것은 소멸시효가 지난 것으로 보이는 임금(2013. 7.~2015. 6. 수당차액)과 연차수당(2013. 10. 7.~2014. 10. 6.)뿐이다.
  나머지가 전부 파기된 것은 양형 조건이 달라지기 때문이다. 나머지 임금의 고의 판단을 상고심이 틀렸다고 하지는 않았다.
- **미증명: 맞음.** 대장의 쟁점은 근로기준법 위반 전체(전액)이고 그 유죄는 유지되지 않았다. 목표 `¬ NoIntent w`는 전액에 대한 고의라서 받을 수 없다.
- **2020노1052-2(퇴직급여법)를 증명으로 둔 것: 맞다고 본다.** 원심판결은 전부 파기됐지만 상고심이 퇴직급여법 부분의 고의 판단은 정당하다고 했다.
  미증명 이유 문장은 "근로기준법 부분을 전부 파기환송"만 적어 판결 전부가 파기된 사실이 빠졌다.
- **환송심:** PRECEDENT_KR 형사 폴더에서 "2022도742"가 나오는 파일은 상고심 한 건이다. 환송심을 찾지 못했다는 주장과 맞는다.
- **부분 증명: 애매.** 내용은 전체 결론의 일부가 맞다. 그러나 목표는 `Offense w`를 정의대로 풀어 쓴 것이다.
  `scripts/ledger/build.py`는 partial의 goal이 허용 목표 목록의 문자열이면 거부하는데, 풀어 쓰면 그 검사를 지나간다(대장 note도 그렇게 적었다).
  `Offense w`가 전체 결론이 아니게 된 경우를 받도록 검사를 고치거나 partial 없이 두는 것은 사람이 정한다.
- `w.owed`는 시효가 지난 것으로 보인다는 임금까지 한 명제로 담는다. 대장 note에 적혀 있다.

### 3. tort766 2025다211537-1 (c4e7ba4b)

- **배척: 맞음.** 원문 3.가의 원심 판단이 장애·신뢰 부여를 부정하고 권리남용이 아니라고 했고, 3.나에서 대법원이 수긍했다. 인용구 a2~a4는 원문에 있다.
- **전제와 결론: 같다.** 목표의 `¬ w.obstructed`, `∀ d, ¬ w.barLiftedOn d`, `∀ d, ¬ w.trustGivenOn d`는 전제 a2~a4를 그대로 낸다(`ha.a2, ha.a3, ha.a4`).
  규칙이 새로 끌어낸 것은 `Lapsed w`뿐이다. 뒤 셋을 "증명했다"고 읽으면 안 되고 "법원이 배척했다고 받았다"고 읽어야 한다.
- **빠진 유형: 애매.** 새 목표는 `grosslyUnfair`를 요구하지 않는다. 원심은 권리남용이 아니라고 일반적으로 결론 냈으므로 `¬ DefenseBarred`까지 받을 수 있다는 해석과,
  그 유형을 다툰 문장이 없으니 두지 않는다는 해석(대장 note)이 갈린다.

### 못 본 것

- 바뀐 Lean 파일의 컴파일, 대장 `check.py` 실행.
- 8bdf9661 범위의 다른 변경(2007나4288 사건번호, 97다44539 공백, `contested_exceptions_tort766_full.md`, 독립 검토 문서 추가분). 요청한 세 항목 밖이다.
