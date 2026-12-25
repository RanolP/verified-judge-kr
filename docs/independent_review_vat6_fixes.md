# vat6 규칙 고침의 독립 검토

2026-12-25. 대상 80e8fd1e(병합 2af780b9). 조문(LEGALIZE_KR)과 대장의 판결 문장으로 직접 봤다. 사람 검토 전이다. 규칙·대장·사건 파일은 고치지 않았다.

## 결과

| # | 항목 | 판정 | 증명 영향 |
|---|---|---|---|
| 1 | 일시 임대·전용 조건이 원문·조문과 맞는가 | **맞음**(조건 자체). "건물에만"의 근거는 **확인 못 함** | 없음 |
| 2 | 판결문이 말하는데 필드가 빈 사건 | 있음(3건+1건). 고침은 **맞음**: 그 때문에 틀려진 증명 없음 | 없음 |
| 3 | `ClosureSupply`의 재화 요건 | **맞음** | 없음 |
| 4 | 2013-02-15 이후 비철거 수용과 경계 날짜 | **맞음** | 없음 |
| 5 | 규칙과 그 부정이 함께 서는 곳 | **틀림**: 남아 있다 | 아래 |

vat6 판결 파일 102개를 병합 뒤 `lake env lean`으로 컴파일했다(2개씩, 98초): exit 0이 102, 그 밖 0, 출력 0.

## 5. 함께 서는 곳 (틀림)

### 5-A. `BusinessTransfer`와 `NotBusinessTransfer` (고친 쪽 문서에 없음)

`BusinessTransfer`의 첫 갈래(`excluded`가 생략 가능 항목뿐)는 사업 동일성을 보지 않는다. `NotBusinessTransfer`의 셋째 갈래(2006. 2. 9. 전 `transfereeSameBusiness = some false`)와 넷째 갈래(횟수 기준 매매업자의 건물)는 `excluded`를 보지 않는다. 평가 술어 없이 사실 값만으로 둘이 함께 선다. 이번 고침이 만든 것은 아니고 전부터 있다.

영향 쟁점: **2002두8800-1, 85누517-1**(증명, `Supplied w ∧ NotBusinessTransfer w`). 두 쟁점의 인정사실을 모두 만족하면서 `Excluded w`도 서는 모델이 있다. 더한 값은 `excluded := some []`(2002두8800-1은 `vatCollectedAndPaid := some false`도)이고 인정사실에는 없는 값이다. 증명문 자체는 맞게 컴파일되며, 틀린 것은 `NotBusinessTransfer`가 `¬ BusinessTransfer`를 뜻하지 않는다는 점이다. 2004두10593-1은 간이과세자 요건이 두 쪽에서 반대라 함께 서지 않는다.

아래 파일 `lake env lean` 출력 없음, exit=0:

```lean
import VerifiedJudgeKr.VAT.Supply.Rules
open VJK VJK.VAT.Supply

-- 2002두8800-1의 인정사실 7개 + excluded = [], vatCollectedAndPaid = false
def k8800 : World := { World.base with date := 19990727, business := some .rental, usedInBusiness := some true, object := some .building, cause := some .sale, actor := some .supplier, transfereeSameBusiness := some false, excluded := some [], vatCollectedAndPaid := some false }
theorem k8800_all : Supplied k8800 ∧ NotBusinessTransfer k8800 ∧ Excluded k8800 :=
  ⟨⟨Or.inl rfl, Or.inl ⟨⟨_, rfl⟩, rfl⟩, rfl, _, rfl, trivial⟩,
   Or.inr (Or.inr (Or.inl ⟨show (19990727 : Nat) < 20060209 by decide, rfl⟩)),
   Or.inl ⟨Or.inl ⟨[], rfl, fun _ h => by cases h⟩,
    fun h => absurd h.1 (show ¬ (20000101 : Nat) ≤ 19990727 by decide), fun _ => rfl⟩⟩

-- 85누517-1의 인정사실 7개 + excluded = []
def k517 : World := { World.base with date := 19810415, business := some .rental, usedInBusiness := some true, object := some .building, cause := some .expropriation, actor := some .supplier, transfereeSameBusiness := some false, excluded := some [] }
theorem k517_all : Supplied k517 ∧ NotBusinessTransfer k517 ∧ Excluded k517 :=
  ⟨⟨Or.inl rfl, Or.inl ⟨⟨_, rfl⟩, rfl⟩, rfl, _, rfl, Or.inl (show (19810415 : Nat) < 20070228 by decide)⟩,
   Or.inr (Or.inr (Or.inl ⟨show (19810415 : Nat) < 20060209 by decide, rfl⟩)),
   Or.inl ⟨Or.inl ⟨[], rfl, fun _ h => by cases h⟩,
    fun h => absurd h.1 (show ¬ (20000101 : Nat) ≤ 19810415 by decide),
    fun h => absurd h.1 (show ¬ (19990101 : Nat) ≤ 19810415 by decide)⟩⟩
```

넷째 갈래(영향 쟁점은 따로 찾지 않았다). 출력 없음, exit=0:

```lean
def m : World := { World.base with date := 19900101, object := some .building, acquisitionsInPeriod := some 1, salesInPeriod := some 2, excluded := some [] }
theorem m_both : BusinessTransfer m ∧ NotBusinessTransfer m :=
  ⟨⟨Or.inl ⟨[], rfl, fun _ h => by cases h⟩,
    fun h => absurd h.1 (show ¬ (20000101 : Nat) ≤ 19900101 by decide),
    fun h => absurd h.1 (show ¬ (19990101 : Nat) ≤ 19900101 by decide)⟩,
   Or.inr (Or.inr (Or.inr ⟨⟨trivial, ⟨1, rfl, by decide⟩, ⟨2, rfl, by decide⟩⟩, Or.inl rfl⟩))⟩
```

### 5-B, 5-C. 고친 쪽이 알고 남긴 둘

`Supplied`가 사업양도 제외를 보지 않는 것과 1981년 전 무상 양도. 아래 파일도 출력 없음, exit=0:

```lean
def b : World := { World.base with date := 19900101, object := some .building, business := some .rental, usedInBusiness := some true, cause := some .transfer, actor := some .supplier, excluded := some [] }
theorem b_both : Supplied b ∧ Excluded b :=
  ⟨⟨Or.inl rfl, Or.inl ⟨⟨_, rfl⟩, rfl⟩, rfl, _, rfl, trivial⟩,
   Or.inl ⟨Or.inl ⟨[], rfl, fun _ h => by cases h⟩,
    fun h => absurd h.1 (show ¬ (20000101 : Nat) ≤ 19900101 by decide),
    fun h => absurd h.1 (show ¬ (19990101 : Nat) ≤ 19900101 by decide)⟩⟩

theorem c : Supplied { World.base with date := 19800101, object := some .building, business := some .rental, usedInBusiness := some true, cause := some .transfer, actor := some .supplier, paid := some false } :=
  ⟨Or.inl rfl, Or.inl ⟨⟨_, rfl⟩, rfl⟩, rfl, _, rfl, trivial⟩
```

영향 쟁점은 고친 쪽 문서(2절·4절)의 목록이며 내가 다시 세거나 컴파일하지 않았다.
- B(내려갈 14건): 2002두8800-1, 2005두10453-1, 2006두14773-1, 2006두2459-1, 2014두1956-2, 85누416-1, 85누517-1, 89누4574-1, 90누6873-1, 91누6221-1, 92누8323-1, 94누15424-1, 95누12132-1, 95누8225-1.
- C(6건): 85누416-1, 2006두14773-1, 98두16644-3, 2010두29192-2, 93누12503-1, 2018두33005-3.

## 1. 일시 임대·전용 조건 (맞음, 건물 한정은 확인 못 함)

조문:
- 법 제6조②(1980·1989·1994·2007 판): "자기의 사업과 관련하여 생산하거나 취득한 재화를 자기의 사업을 위하여 직접사용ㆍ소비하는 경우에 대통령령이 정하는 것".
- 영 제15조① 제1호(1982·1990·1994·1996 판): "부가가치세가 면제되는 … 사업을 위하여 사용 또는 소비되는 재화". 일시 사용이나 취득 목적의 문언은 없다. 2008. 2. 22. 판에 매입세액 불공제 제외가 붙었다(`InputOk 20080222`와 맞다).
- 따라서 두 조건은 조문이 아니라 법리이고, 규칙도 [법리]로 적었다.

판결:
- 83누30 s18 "분양이 될 때까지 일시적, 잠정적으로 임대한 것 … 자가 공급에 해당한다고는 볼 수 없다". s10은 분양 목적 아파트다. `leasedPendingSale`과 맞다.
- 90누2383 s20 "분양목적으로 건축한 … 분양될 때까지 일시적·잠정적으로 임대한 경우". 맞다.
- 86누422 s8 "준공취득 전에 … 면세사업인 보험업용으로 사용키로 확정 … 자가공급으로 볼 수 없고". `exemptBeforeCompletion`과 맞다. 같은 문장의 둘째 이유(세액을 재계산해 신고납부해 누탈이 없다)는 규칙에 없다.
- 91누13229 s12 "과세사업을 위하여 생산 또는 취득함으로써 그 매입세액을 공제받은 재화를 … 면세사업에 전용하는 경우". 취지가 맞다. 다만 이 사건의 재화는 **선박(동산)**이고 문장은 모든 재화에 관한 것이다.

건물 한정:
- 일시 임대와 준공 전 확정이라는 두 사실 형태가 건물 사안에서 나온 것은 맞다.
- 동산이면 달라진다는 조문이나 문장은 찾지 못했다. 오히려 2014두1956 s12는 승용차(동산)에 대해 "이를 일시적·잠정적인 사용행위로 볼 수 없다"고 해, 일시 사용 여부를 동산에서도 따진다(비영업용 전용 갈래이고 규칙의 그 갈래에는 조건이 없다).
- 그래서 동산에 두 사실을 적어도 `SelfSupply`가 선다(아래, 출력 없음 exit=0). 지금 대장에는 이 때문에 달라지는 증명이 없다.
- 94누149-3과의 갈림: s27의 알루미늄 창틀은 `object = .movable`이라 조건 밖이다. 원문에서 갈리는 점은 목적물이 동산이라는 것이 아니라, 면세 용역에 직접 써 버렸고(s29) 일시 사용이나 준공 전 확정 같은 사정이 주장되지 않았다는 것이다(원고 주장 s28은 공통매입세액 안분). `object` 조건은 결과를 맞추는 대용이다.

```lean
def d : World := { World.base with date := 19900101, object := some .movable, business := some .manufacture, usedInBusiness := some true, use := some .exemptBusiness, exemptBeforeCompletion := true, leasedPendingSale := True }
theorem d_self : SelfSupply d :=
  ⟨⟨⟨_, rfl⟩, rfl⟩, Or.inl ⟨rfl, fun h => by simp [NoConversion, IsBuilding, d] at h,
    fun h => absurd h (show ¬ (20080222 : Nat) ≤ 19900101 by decide)⟩⟩
```

## 2. 빈 필드

판결문은 말하는데 필드가 비어 있는 사건(모두 미증명):
- 83누30-1: `leasedPendingSale`(s18). 인정사실은 `object`, `business`뿐이다.
- 90누2383-4: `leasedPendingSale`(s20). 인정사실은 `object`뿐이다.
- 86누422-1: `exemptBeforeCompletion`(s8). 인정사실은 `object`, `business`뿐이다. 평가가 아닌 사실인데 옮기지 않았다.
- 84누279-1: s10 "일시적, 잠정적으로 타에 임대"(원심 판시). 이 대장의 자가공급 목표는 없다.

`SelfSupply`가 목표인 대장은 94누149-3(긍정, 동산), 2010두23170-1·91누13229-3(부정, `use` 값으로 섬) 셋이고 기본값 때문에 틀려지는 것은 없다. 위 셋은 `use`가 인정사실에 없어 지금 인정사실만으로는 `SelfSupply`도 증명되지 않는다. 검색은 vat6 대장에서 "일시적·잠정·자가공급·전용·분양될 때까지" 낱말로 걸린 것 가운데 골라 읽었다. 다른 표현을 쓴 사건은 놓쳤을 수 있다.

## 3. 재화 요건 (맞음)

법 제6조④는 "사업을 폐지하는 때에 잔존하는 **재화**"다(1980·1989·1994·2007 판). `Goods`를 요구하는 것이 맞다. 2007 판의 매입세액 불공제 제외는 `InputOk 20070101`이 맡는다.

- `ClosureSupply`를 긍정하는 증명은 90누1960-1뿐이고 `object = .movable`이라 그대로 선다.
- 부정하는 90누4785-2, 95누12132-2는 `¬ CausedBeforeClosure`로 선다.
- 요건 때문에 결론이 바뀌는 사건은 없다.

## 4. 수용 (맞음)

- 대통령령 제19892호(2007-02-28) 영 제14조④: "해당 재화를 철거하는 조건으로 그 재화에 대한 대가를 받는 경우". 부칙 제2조는 시행 후 공급분부터.
- 제24359호(2013-02-15): "수용된 재화에 대한 대가를 받는 경우"로 바꿔 철거 조건을 없앴다. 부칙 제1조는 공포일 시행(단서의 두 조문은 제14조④가 아니다), 제2조는 "이 영 시행 후 재화 … 를 공급하거나 … 분부터".
- `w.date < 20130215 ∧ demolitionCompensation = some false`의 경계가 이와 맞다. 경계 `example`은 모듈 빌드로 통과했다.
- 2013. 2. 15. 뒤에는 `paid`를 보지 않고 모두 공급이 아니다. 조문은 "대가를 받는 경우"지만 대가 없는 수용은 상정하기 어렵다.
- 2013. 7. 1. 전부개정 영 제18조③은 대조하지 않았다.

## 사람이 정할 것

1. `BusinessTransfer`의 첫 갈래에 동일성 요건을 걸지, `NotBusinessTransfer`를 `¬ BusinessTransfer`로 쓸 수 없는 것으로 둘지(5-A).
2. `NoConversion`의 건물 한정을 남길지(1).
3. 86누422의 `exemptBeforeCompletion`을 인정사실로 옮길지(2).
