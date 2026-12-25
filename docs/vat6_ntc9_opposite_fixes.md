# vat6·ntc9: 반대 결론이 증명되는 곳 고치기

2026-12-25. 시작 커밋 X = f18652ca(d7911d5e 병합). 지적 출처: 563a96d8의 `docs/unproved_review_vat17_ntc9_vat6_nts22_nts47_defamation.md`, 수용은 ff79506c의 `docs/independent_review_vat6_ntc9_period.md`. 사람 검토 전이다.

원칙: 그 판결 밖의 근거가 있고 내려갈 증명이 0건일 때만 고친다. 해석이 갈리는 것, `identityKept`를 평가로 받는 것, 원심 선고일을 거래일 상한으로 쓰는 것은 상태를 바꾸지 않는다.

## 결과

| # | 지적 | 재현 | 판정 | 고침 |
|---|---|---|---|---|
| 1a | `SelfSupply`에 일시·잠정 임대 제외가 없다(83누30-1, 90누2383-4) | 됨 | 맞음. 두 판결이 같은 법리 | **고침** (건물) |
| 1b | "과세사업용으로 취득해 전용" 조건이 없다(86누422-1) | 됨 | 맞음. 91누13229가 제도 취지로 같은 말 | **고침** (건물, 준공 전 확정) |
| 2 | `Supplied`가 사업양도 제외를 안 본다(2005두10002-1) | 됨 | 맞음(법 제6조⑥) | 안 고침: 증명 14건이 내려간다 |
| 3 | `ClosureSupply`에 재화 요건이 없다(2011두3623-2) | 됨 | 맞음(법 제6조④ "재화") | **고침** |
| 4 | 1981년 전 무상 양도에도 `Supplied` | 됨 | 맞음(영 제14조 제4호 "대가를 받고") | 안 고침: 증명 2건·부분 4건이 내려간다 |
| 5 | 틀린 미증명 이유 5건 | 일부 | 아래 | 문구만 고침 |
| 6a | ntc9 `Defective`가 고지서 단위 | 됨 | 맞음 | 안 고침: 목표 구조 변경 |
| 6b | `OmissionNotVoid`가 82누420·83누393 사실에도 선다 | 됨 | 술어는 맞고 목표 분류가 넓다 | 안 고침: 목표 구조 변경 |
| 추가 | 2013-02-15 뒤의 비철거 수용을 `Supplied`로 증명 | 됨 | 맞음(대통령령 제24359호) | **고침** |

## 전후 수

| 영역 | 전: 증명 / 부분 / 미증명 | 후 |
|---|---|---|
| vat6 | 29 / 25 / 65 | 29 / 25 / 65 |
| ntc9 | 30 / 2 / 20 | 30 / 2 / 20 |

컴파일(`lean -R .`, `LEAN_NUM_THREADS=2`): vat6 `Rules` 빌드 뒤 판결 파일 102/102 exit 0·출력 없음. ntc9 46/46 exit 0·출력 없음. 두 영역의 대장 148개(102, 46)로 판결 파일을 다시 만들어도 차이가 없다.

## 1. 자가공급

- 근거: 83누30·90누2383(분양 목적 건물의 분양 때까지의 일시적·잠정적 임대는 자가공급이 아니다). 86누422(준공취득 전에 면세사업용으로 확정하면 전용이 아니다), 91누13229(영 제15조① 제1호의 취지는 과세사업을 위해 취득해 매입세액을 공제받은 재화의 전용).
- 고침: `NoConversion w := IsBuilding w ∧ (w.leasedPendingSale ∨ w.exemptBeforeCompletion = true)`. 면세사업 사용 갈래만 이 조건을 본다. 94누149-3은 `object = .movable`로 조건을 벗어난다(증명문 한 줄 추가).
- **좁게 고친 것이다.** 두 법리를 모든 재화에 걸면 94누149-3이 내려간다(일시 사용 필드를 모든 재화에 건 시험에서 1건 실패). 동산의 취득 목적은 규칙이 묻지 않는다.
- 두 필드의 기본값은 거짓이다. 그 사실을 적지 않은 World는 전처럼 자가공급이 선다. 고친 뒤 "실패"하는 것은 그 사실을 적은 World다.
- 83누30-1, 90누2383-4, 86누422-1은 상태를 안 바꿨다. 앞의 둘은 `leasedPendingSale`이 곧 결론인 평가다.

## 2. 사업양도 제외

`Supplied`에 `¬ BusinessTransfer`를 더하면 `identityKept`가 제약 없는 평가라, 날짜 걸린 단서 요건을 거짓으로 만드는 인정사실이 있어야 증명이 남는다. 공급 목표 증명 15건 가운데 2004두10593-1(간이과세자 양수, 2002년)만 남는다. 내려갈 14건(인정사실을 보고 셌고 컴파일해 세지는 않았다): 2002두8800-1, 2005두10453-1, 2006두14773-1, 2006두2459-1, 2014두1956-2, 85누416-1, 85누517-1, 89누4574-1, 90누6873-1, 91누6221-1, 92누8323-1, 94누15424-1, 95누12132-1, 95누8225-1.

## 3. 폐업 잔존재화

`ClosureSupply` 맨 앞에 `Goods`를 더했다. 90누1960-1, 90누4785-2, 95누12132-2는 증명문의 연언지 위치만 고쳤다. 2011두3623-2는 상태를 안 바꿨다.

## 4. 1981년 전 "대가를 받고"

- 조문: 영 제14조 제4호는 1979-12-31 판(bf97a4b4533)에 "대가를 받고"가 있고, 1980-12-31 개정(대통령령 제10121호, 1981-01-01 시행, 부칙 제2조)에서 빠졌다.
- `.inKind`, `.transfer`, `.loanReturn`에 `19810101 ≤ date ∨ paid = some true`를 건 시험에서, 거래일이나 대가 사실이 없는 증명이 내려간다: 85누416-1, 2006두14773-1(증명), 98두16644-3, 2010두29192-2, 93누12503-1, 2018두33005-3(부분). 무상 여부만 막는 식으로 적어도 거래일이 필요하다.
- 85누416-1은 판결의 거래일을 인정사실로 더하면 남을 수 있다(하지 않았다).

## 5. 미증명 이유

| 쟁점 | 지적 | 확인 | 고친 문구의 요지 |
|---|---|---|---|
| 2011두3623-1 | "양도를 전제해야 한다"가 틀림 | 맞음. 채납 완료일을 `contractedOn`으로 적으면 `¬ ClosureSupply`(`r5a`) | 그 날을 원인일로 볼지는 사람 |
| 97누3224-1 | "거래일 없음"이 과함 | 원심 선고 전이라는 것은 알 수 있다 | 선고일 상한은 사람 |
| 90누2376·90누9476·91누13014 | `identityKept` 경로를 말하지 않음 | **절반만 맞음.** `identityKept`만으로는 거래일 없이 `Excluded`가 서지 않는다(`r5b`). 1999년 전 거래일이 있으면 선다(`r5c`) | 평가와 거래일이 함께 필요 |

규칙을 고쳐 낡아진 이유(83누30-1, 90누2383-4, 86누422-1, 2011두3623-2)도 문구를 맞췄다.

## 6. ntc9

- 6a 재현(`t1`): 본세를 묻는 World에 가산세 사실이 들어가면 `Defective w`가 선다. 대상 처분을 가리키는 인자를 `Required`·`Defective`에 두면 목표에 닿는 쟁점은 `Defective` 증명 4(2005두5505-1, 2010두12347-2, 2014두44434-2, 98두10738-1), `Required` 부분 2(82누420-1, 83누393-1), `Required`를 쓰는 `Omitted` 증명 14, 합 20이다.
- 6b 재현(`t2`): 산출근거 누락 사실만으로 `OmissionNotVoid w .basis`. 이 목표를 쓰는 증명 4건(83누22-1, 83누55-1, 87누545-2, 99두3089-1)은 무효를 다룬 쟁점이다. 목표 종류를 나누면 이 4건이 영향을 받는다. 82누420·83누393의 대장은 이 목표를 쓰지 않는다.

## 추가: 2013-02-15 뒤의 수용

- 조문: 영 제14조④는 제19892호(2007-02-28)에서 "철거하는 조건으로" 받는 대가만 뺐고, 제24359호(2013-02-15, ccf610c3716)가 그 문구를 없앴다. 부칙 제2조는 시행 후 공급분부터.
- 고침: `ExpropriationSupplies w := w.date < 20070228 ∨ (w.date < 20130215 ∧ w.demolitionCompensation = some false)`. 2013-02-14/15 경계 `example` 2개를 더했다. 수용 증명 85누517-1(1981년)은 그대로다.

## 시험

아래 조각은 머리 두 줄(`import VerifiedJudgeKr.VAT.Supply.Rules`, `open VJK VJK.VAT.Supply`. ntc9는 `NTS.Notice`)을 뺀 것이고, 조각 하나가 파일 하나다(`opp`, 고친 뒤 `opp`, 수용, `after`, `items`, `nt`). 전제는 World 값뿐이다. 고치기 전 규칙(X)에서 `opp`가 exit 0:

```lean
-- 1: 분양될 때까지 임대한 아파트(83누30)·준공 전 면세용 확정(86누422) 사실. 반대 결론 SelfSupply
def apt : World := { World.base with date := 19810101, object := some .building, business := some .construction, usedInBusiness := some true, use := some .exemptBusiness }
theorem o1 : SelfSupply apt := ⟨⟨⟨_, rfl⟩, rfl⟩, Or.inl ⟨rfl, fun h => absurd h (show ¬ (20080222 : Nat) ≤ 19810101 by decide)⟩⟩
-- 3: 재산적 가치 없는 무체물의 폐업 잔존. 반대 결론 ClosureSupply
def junk : World := { World.base with date := 20060331, object := some .intangible, propertyValue := False, business := some .otherTaxable, closedOn := some 20060331, heldAtClosure := some true }
theorem o3 : ClosureSupply junk := ⟨⟨_, rfl⟩, ⟨_, rfl⟩, rfl, fun h => absurd h (show ¬ (20070101 : Nat) ≤ 20060331 by decide), by simp [CausedBeforeClosure, junk, World.base]⟩
```

고친 뒤, 같은 사실에 빠졌던 판단을 더해 반대 결론을 증명하려 하면 exit 1(`o1`, `o3`의 남는 목표가 `False`). 수용은 `decide`가 `20130215 < 20130215`를 거짓으로 판정해 exit 1:

```lean
-- 1: 분양될 때까지 임대한 아파트(83누30)·준공 전 면세용 확정(86누422) 사실. 반대 결론 SelfSupply
def apt : World := { World.base with date := 19810101, object := some .building, business := some .construction, usedInBusiness := some true, use := some .exemptBusiness }
theorem o1 : SelfSupply { apt with leasedPendingSale := True } := ⟨⟨⟨_, rfl⟩, rfl⟩, Or.inl ⟨rfl, by simp [NoConversion, IsBuilding, apt, World.base], fun h => absurd h (show ¬ (20080222 : Nat) ≤ 19810101 by decide)⟩⟩
-- 3: 재산적 가치 없는 무체물의 폐업 잔존. 반대 결론 ClosureSupply
def junk : World := { World.base with date := 20060331, object := some .intangible, propertyValue := False, business := some .otherTaxable, closedOn := some 20060331, heldAtClosure := some true }
theorem o3 : ClosureSupply junk := ⟨by simp [Goods, junk, World.base], ⟨_, rfl⟩, ⟨_, rfl⟩, rfl, fun h => absurd h (show ¬ (20070101 : Nat) ≤ 20060331 by decide), by simp [CausedBeforeClosure, junk, World.base]⟩
```

```lean
def ex : World := { World.base with date := 20130215, object := some .building, business := some .rental, usedInBusiness := some true, cause := some .expropriation, demolitionCompensation := some false, actor := some .supplier }
theorem opp : Supplied ex := ⟨Or.inl rfl, Or.inl ⟨⟨_, rfl⟩, rfl⟩, rfl, _, rfl, Or.inr ⟨show (20130215 : Nat) < 20130215 by decide, rfl⟩⟩
```

고친 뒤 반대쪽이 서는 모델과, 그 사실이 없으면 전과 같다는 것(exit 0):

```lean
def apt : World := { World.base with date := 19810101, object := some .building, business := some .construction, usedInBusiness := some true, use := some .exemptBusiness }
def junk : World := { World.base with date := 20060331, object := some .intangible, propertyValue := False, business := some .otherTaxable, closedOn := some 20060331, heldAtClosure := some true }
theorem not1a : ¬ SelfSupply { apt with leasedPendingSale := True } := by
  rintro ⟨_, (⟨_, h, _⟩ | ⟨h, _⟩ | h)⟩
  · exact h ⟨Or.inl rfl, Or.inl trivial⟩
  · simp [apt, World.base] at h
  · simp [apt, World.base] at h
theorem not1b : ¬ SelfSupply { apt with exemptBeforeCompletion := true } := by
  rintro ⟨_, (⟨_, h, _⟩ | ⟨h, _⟩ | h)⟩
  · exact h ⟨Or.inl rfl, Or.inr rfl⟩
  · simp [apt, World.base] at h
  · simp [apt, World.base] at h
-- 사실이 없으면(일시 임대도 사전 확정도 아니면) 자가공급은 그대로 선다
theorem keep1 : SelfSupply apt :=
  ⟨⟨⟨_, rfl⟩, rfl⟩, Or.inl ⟨rfl, fun h => by simp [NoConversion, apt, World.base] at h, fun h => absurd h (show ¬ (20080222 : Nat) ≤ 19810101 by decide)⟩⟩
theorem not3 : ¬ ClosureSupply junk := by
  rintro ⟨h, _⟩; simp [Goods, junk, World.base] at h
theorem keep3 : ClosureSupply { junk with object := some .movable } :=
  ⟨by simp [Goods], ⟨_, rfl⟩, ⟨_, rfl⟩, rfl, fun h => absurd h (show ¬ (20070101 : Nat) ≤ 20060331 by decide), by simp [CausedBeforeClosure, junk, World.base]⟩
```

고치지 않은 2·4와 이유 확인(exit 0):

```lean
-- 2: 2005두10002-1 사실에서 Supplied (고치지 않음)
theorem o2 (w : World) (hc : w.cause = some .sale) (ho : w.object = some .building) (hb : w.business = some .rental) (hu : w.usedInBusiness = some true) (ha : w.actor = some .supplier) : Supplied w :=
  ⟨Or.inl ho, Or.inl ⟨⟨_, hb⟩, hu⟩, ha, _, hc, trivial⟩
-- 4: 1981년 전 무상 양도에도 Supplied (고치지 않음)
theorem o4 : Supplied { World.base with date := 19800101, object := some .building, business := some .rental, usedInBusiness := some true, cause := some .transfer, actor := some .supplier, paid := some false } :=
  ⟨Or.inl rfl, Or.inl ⟨⟨_, rfl⟩, rfl⟩, rfl, _, rfl, trivial⟩
-- 5: 2011두3623-1, 채납일을 계약 원인일로 적으면
theorem r5a (w : World) (hc : w.closedOn = some 20060331) (hk : w.contractedOn = some 20060328) : ¬ ClosureSupply w := by
  intro h; exact h.2.2.2.2.2 ⟨_, _, hk, hc, by decide⟩
-- 5: identityKept만 받으면 거래일 없이는 Excluded가 서지 않는다 / 1999년 전이면 선다
theorem r5b : ¬ Excluded { World.base with date := 20020101, identityKept := True, transfereeSimplified := some true, cause := some .transfer } := by
  rintro (h | h | h)
  · exact absurd (h.2.1 ⟨show (20000101 : Nat) ≤ 20020101 by decide, show (20020101 : Nat) < 20060209 by decide⟩) (by simp)
  · simp at h
  · simp at h
theorem r5c (w : World) (hk : w.identityKept) (hd : w.date < 19990101) : Excluded w := by
  refine Or.inl ⟨Or.inr hk, fun h => ?_, fun h => ?_⟩
  · exact absurd (Nat.lt_of_le_of_lt h.1 hd) (by decide)
  · exact absurd (Nat.lt_of_le_of_lt h.1 hd) (by decide)
```

ntc9(exit 0):

```lean
-- 본세와 가산세를 한 고지서로 고지: 본세의 답을 묻는 World에도 가산세 사실이 들어가면 Defective
theorem t1 (w : World) (p q : Penalty) (hp : p ∈ w.penalties) (hq : q ∈ w.penalties) (h : p ≠ q)
    (hm : Item.separation ∈ w.missing) (hl : Item.separation ∈ w.priorLacks) : Defective w :=
  ⟨.separation, .separatePenalties p q hp hq h, hm, hl⟩
-- 산출근거 누락 사실만으로 OmissionNotVoid (취소사유인지와 무관)
theorem t2 (w : World) (h : Item.basis ∈ w.missing) : OmissionNotVoid w .basis := ⟨h, Or.inr rfl⟩
```

## 사람이 정할 것

1. `leasedPendingSale`을 판단 전제로 받아 83누30-1·90누2383-4를 증명으로 셀지.
2. `identityKept`를 평가로 받을지, 원심 선고일을 거래일 상한으로 쓸지(2·5).
3. 14건을 내리고 `Supplied`가 사업양도를 보게 할지, 목록의 목표를 나눌지.
4. 1981년 전 요건을 넣고 6건을 내릴지.
5. 2011두3623-1의 채납 완료일을 계약 원인일로 볼지.
6. ntc9의 목표 구조(처분 인자, 목표 종류).
