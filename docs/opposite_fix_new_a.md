# 반대 결론 결함 수정 (ntc9, vat6, pit94, acq7)

기준 커밋 `8dc71081`. 재현 코드는 `git show ed79c45f:docs/opposite_check_new_a.md`의 R1~R4, R8을 그대로 썼다. 명령은 영역의 `Rules`를 만든 뒤 `lake env lean <파일>`.

## ntc9: 치유가 위법 결론에 걸려 있지 않음 (2008두5773-1, 92누13981-1, 2010두12347-1)

수정: 흠 `Omitted`(필요 사항 누락)와 위법 `Defective`(누락 ∧ 그 사항이 `priorLacks`, 곧 보완되지 않았다는 법원의 인정·판단)를 나눴다.
근거: 치유는 판례 법리다(2008두5773 s16, 2010두12347 s56, 92누13981 s9). 국세징수법 제9조(1986-12-31, 2007-12-31 개정본)에는 치유 조문이 없다.

고치기 전 (R8):

```
'VJK.NTS.Notice.c2008du5773_defective' depends on axioms: [propext]
'VJK.NTS.Notice.c92nu13981_defective' depends on axioms: [propext]
'VJK.NTS.Notice.c2010du12347_defective' depends on axioms: [propext]
exit 0
```

고친 뒤 (같은 R8):

```
R8.lean:11:41: error: application type mismatch
  ⟨Required.localBase Item.rate f1 (Or.inr rfl), f2⟩
argument
  f2
has type
  Item.rate ∈ w.missing : Prop
but is expected to have type
  Item.rate ∈ w.missing ∧ NotInPrior w Item.rate : Prop
R8.lean:18:41: error: application type mismatch  (같은 꼴, f2.right)
R8.lean:23:32: error: application type mismatch  (같은 꼴, Item.basis)
'VJK.NTS.Notice.c2008du5773_defective' depends on axioms: [propext, sorryAx]
'VJK.NTS.Notice.c92nu13981_defective' depends on axioms: [propext, sorryAx]
'VJK.NTS.Notice.c2010du12347_defective' depends on axioms: [propext, sorryAx]
exit 1
```

`sorryAx`는 오류가 난 증명에 Lean이 붙인 표시다. 다른 길: 세 사건의 findings를 모두 만족하면서 `¬ Defective`인 세계를 만들었으므로 그 전제만으로는 어떤 증명도 없다.

```lean
theorem cm2008du5773 : ∃ w : World, w.tax = some .local ∧ .rate ∈ w.missing ∧
    (⟨.preNotice, [.base, .rate, .amount]⟩ : Doc) ∈ w.priorDocs ∧ ¬ Defective w :=
  ⟨{ World.base with tax := some .local, missing := [.rate], priorDocs := [⟨.preNotice, [.base, .rate, .amount]⟩] },
    rfl, by simp, by simp, fun ⟨_, _, _, h⟩ => by simp [NotInPrior, World.base] at h⟩
-- cm92nu13981 (missing := [.base, .rate]), cm2010du12347 (missing := [.basis])도 같은 꼴
```

```
'VJK.NTS.Notice.cm2008du5773' depends on axioms: [propext]
'VJK.NTS.Notice.cm92nu13981' depends on axioms: [propext]
'VJK.NTS.Notice.cm2010du12347' depends on axioms: [propext]
'VJK.NTS.Notice.omitted2010du12347' depends on axioms: [propext]
exit 0
```

`Omitted`는 세 사건에서 그대로 선다. 법원도 흠은 인정하고 치유를 말했다. `¬ PriorCured`를 요건으로 두는 제안은 `priorDocs`가 열린 목록이라 위법 18건 전부에서 증명할 수 없어 쓰지 않았다.

| | 증명됨 | 약한 목표 |
|---|---:|---:|
| 전 | 30 | 11 |
| 후(채택) | 30 (위법 18건 중 `Defective` 4, `Omitted` 14) | 25 |
| 대안: 위법 목표를 `Defective`만 | 16 | 11 |

## vat6-① `¬ BusinessTransfer`, `¬ Excluded`가 증명됨 (2006두17895-1, 97누3224-1)

수정: `BusinessTransfer`의 승계 요건을 (빼도 되는 항목만 제외) ∨ `identityKept`(동일성 유지 평가)로 했다. 단서 요건은 그대로다.
근거: 시행령 제17조②(1996-12-31, 2004-03-17 개정본)는 "모든 권리와 의무의 포괄 승계"와 빼도 되는 것을 정한다. 동일성 유지·경영주체 교체라는 정의와 종업원 미승계가 장애가 아니라는 것은 판례 법리다(2006두17895 s7, 97누3224 s8).

고치기 전 (R1):

```
'VJK.VAT.Supply.c2006du17895_not_transfer' depends on axioms: [propext, Quot.sound]
'VJK.VAT.Supply.c97nu3224_not_excluded' depends on axioms: [propext, Quot.sound]
exit 0
```

고친 뒤 (R1):

```
R1.lean:8:55: error: unsolved goals
⊢ w.identityKept →
    (20000101 ≤ w.date → w.date < 20060209 → w.transfereeSimplified = some false) →
      19990101 ≤ w.date ∧ w.date < 20070101 ∧ ¬w.vatCollectedAndPaid = some false
R1.lean:14:56: error: unsolved goals  (같은 목표)
'VJK.VAT.Supply.c2006du17895_not_transfer' depends on axioms: [propext, sorryAx, Classical.choice, Quot.sound]
'VJK.VAT.Supply.c97nu3224_not_excluded' depends on axioms: [propext, sorryAx, Classical.choice, Quot.sound]
exit 1
```

다른 길: findings를 모두 만족하면서 `Excluded`가 참인 세계를 만들었다(`cm2006du17895`, `cm97nu3224`). 그러므로 findings만으로는 `¬ BusinessTransfer`, `¬ Excluded`의 증명이 없다.

```
'VJK.VAT.Supply.cm2006du17895' does not depend on any axioms
'VJK.VAT.Supply.cm97nu3224' depends on axioms: [propext]
exit 0
```

두 쟁점은 법원 방향(`Excluded`)도 여전히 미증명이다. 단서 요건(2006두17895)과 거래일(97누3224)이 원문에 없다.

## vat6-② 폐업 전에 계약한 재화가 잔존재화로도 섬 (95누12132-2)

수정: `ClosureSupply`에 `¬ CausedBeforeClosure w`.
근거: 구 부가가치세법 제6조④, 제9조④, 시행령 제21조① 단서("폐업 전에 공급한 재화의 공급시기가 폐업일 이후에 도래하는 경우에는 그 폐업일"; 1981-12-31, 1987-07-01, 1996-12-31 개정본), 95누12132 s9·s11, 2005두10453 s7.

고치기 전 (R2):

```
'VJK.VAT.Supply.c95nu12132_both' depends on axioms: [propext, Quot.sound]
exit 0
```

고친 뒤 (R2):

```
R2.lean:17:2: error: unsolved goals
case refine_3
⊢ ¬CausedBeforeClosure w
'VJK.VAT.Supply.c95nu12132_both' depends on axioms: [propext, sorryAx, Quot.sound]
exit 1
```

같은 전제(`heldAtClosure = some true` 포함)에서 이제 반대가 증명된다. `¬ ClosureSupply`가 서므로 `ClosureSupply`를 얻는 길은 없다.

```
'VJK.VAT.Supply.c95nu12132_not_closure' does not depend on any axioms
```

## vat6 증명 수

| 세트 | 전 | 후 | 내려감 | 새로 |
|---|---:|---:|---|---|
| 보정용 | 7 | 7 | 없음 | 없음 |
| 검증용 | 5 | 5 | 없음 | 없음 |
| hold-out | 15 | 17 | 없음 | 90누4785-2, 95누12132-2 (`¬ ClosureSupply`, 약한 목표, 판단 전제 없음) |

90누1960-1(`ClosureSupply`)은 폐업 뒤 경락일(s7 "1983.5.6. 및 5.24. … 경락")을 `contractedOn`으로 더해 유지했다.

## vat6에서 고치지 않은 것 (사람이 정할 것)

- 90누7104-1: **못 고침**. 매매업자가 아닌 임대업자의 점포 양도가 재화의 공급인지는 레포 주인이 정할 법 해석이라 작업 지시에서 고치지 말라고 한 항목이다. 법원(과세 위법)과 반대인 `Supplied`가 지금도 증명된다.

  고치기 전(`8dc71081`)과 고친 뒤의 R6 출력은 같다.

  ```
  'VJK.VAT.Supply.c90nu7104_supplied' depends on axioms: [propext, Quot.sound]
  exit 0
  ```

  과세 아님 쪽 근거: 법원은 부동산매매업자가 아니라는 이유로 과세를 위법하다고 했다. 과세 쪽 근거: 법 제6조①은 계약상·법률상 모든 원인의 인도·양도를 공급으로 하고, 91누6221 s16 등은 임대업에 쓰던 건물의 양도를 과세라 한다. 90누7104는 임대업 자산의 양도라는 점을 판단하지 않았다.
- 95누12132의 `heldAtClosure`: 물리적 보유로 읽는 근거는 명도(1992. 6. 13.)가 폐업일(5. 29.) 뒤라는 것(s10). 공급 여부로 읽는 근거는 s9·s11이 폐업 전 공급분은 "잔존하는 재화"가 아니라고 하는 것. ②를 고친 뒤에는 어느 쪽이든 이 사건의 결론이 같다.

## pit94: 사업소득인데 `Taxable`, `LandCharge`가 섬 (97누17674-1)

수정: `Taxable` = (열거 자산 갈래) ∧ `¬ BusinessExcluded`. 분류일 뿐인 `LandCharge`·`RightCharge`는 `LandItem`·`RightItem`으로 이름을 바꾸고 약한 목표로 뒀다.
근거: 사업소득과 양도소득의 구별은 판례 법리다(97누17674 s9·s10). 소득세법 1987-05-30 개정본 제20조·제23조는 두 소득을 따로 들 뿐이다.

고치기 전 (R3):

```
'VJK.PIT.CapitalAsset.c97nu17674_taxable' depends on axioms: [propext, Quot.sound]
exit 0
```

고친 뒤 (같은 R3, `LandCharge`라는 이름이 없어져 실패):

```
R3.lean:9:16: error: function expected at
  LandCharge
term has type
  ?m.141
R3.lean:10:11: error: function expected at
  LandCharge
term has type
  x✝
R3.lean:10:30: error: invalid argument, variable is not a proposition or let-declaration
R3.lean:10:30: error: simp made no progress
'VJK.PIT.CapitalAsset.c97nu17674_taxable' depends on axioms: [sorryAx]
exit 1
```

이름 때문만이 아닌지 보려고 `LandCharge`→`LandItem`으로만 바꾼 R3:

```
R3b.lean:11:9: error: application type mismatch
  And.intro (Or.inl h)
argument
  Or.inl h
has type
  LandItem w ∨ ?m.743 : Prop
but is expected to have type
  Taxable w : Prop
'VJK.PIT.CapitalAsset.c97nu17674_taxable' depends on axioms: [propext, sorryAx, Quot.sound]
exit 1
```

다른 길: R3의 전제에서는 이제 `¬ Taxable`이 서고(`c97nu17674_not_taxable`), a1 없이 f1~f3만으로도 `¬ Taxable`인 세계가 있다(`cm97nu17674`).

```
'VJK.PIT.CapitalAsset.c97nu17674_not_taxable' does not depend on any axioms
'VJK.PIT.CapitalAsset.cm97nu17674' does not depend on any axioms
exit 0
```

`LandItem w`는 97누17674에서 계속 선다. 양도 대상이 토지라는 분류이고 과세 결론이 아니다.

| | 전 | 후 |
|---|---:|---:|
| 증명 (보정용/검증용/hold-out) | 4/1/0 | 4/1/0 |
| 약한 목표 | 2 | 3 (2011두23016이 `Taxable`→`LandItem`) |

## acq7: 상속이면 언제나 취득 (2015두52296-3)

수정: `Acquired`의 상속 갈래를 `True`에서 평가 술어 `decedentOwned`(상속 개시 때 피상속인의 것. 등기 명의만 있고 무효면 아님)로 바꿨다.
근거: 구 지방세법 제105조 제9항(2000-12-29, 2009-12-30 개정본, 1995. 12. 6. 신설, 부칙 제1조로 1996. 1. 1. 시행), 제7조 제7항(2010-12-27, 2015-12-29 개정본): 상속인이 "상속받는 물건"을 취득한 것으로 본다.
부동산실명법 제4조: 명의신탁약정에 따른 물권변동은 무효(1995. 7. 1. 시행, 기존 명의신탁은 제11조의 1년 유예 뒤 제12조 제1항으로 적용). 사건의 상속일은 판결에 없어 어느 개정본인지는 특정하지 못했다(읽은 판들의 이 문언은 같다).

고치기 전 (R4):

```
'VJK.LocalTax.Acquisition.c2015du52296_liable' depends on axioms: [propext]
'VJK.LocalTax.Acquisition.c2015du52296_acquired' does not depend on any axioms
exit 0
```

고친 뒤 (R4):

```
R4.lean:15:26: error: unsolved goals
⊢ w.decedentOwned
R4.lean:19:91: error: unsolved goals
⊢ w.decedentOwned
'VJK.LocalTax.Acquisition.c2015du52296_liable' depends on axioms: [propext, sorryAx]
'VJK.LocalTax.Acquisition.c2015du52296_acquired' depends on axioms: [sorryAx]
exit 1
```

다른 길: R4의 가정(cause, 날짜, 예외 부존재)을 모두 만족하면서 `¬ Acquired ∧ ¬ Liable`인 세계가 있다(`cm2015du52296`).

```
'VJK.LocalTax.Acquisition.cm2015du52296' depends on axioms: [propext]
exit 0
```

| 세트 | 증명 전 | 후 | 내려감 | 새로 |
|---|---:|---:|---|---|
| 보정용 | 17 | 17 | 없음 (2005두9491-1은 판단 전제 a1 추가) | 없음 |
| 검증용 | 14 | 15 | 없음 (2015두52296-1은 a1 추가) | 2015두52296-3 `¬ Liable` (순환 표시) |
| hold-out | 21 | 21 | 없음 | 없음 |

2015두52296-3의 새 증명은 소유권자가 교회이고 피상속인은 명의수탁자라는 원심 판단(s19, s20에서 수긍)을 `¬ decedentOwned`로 받는다. 다툼이 된 요건이라 순환 표시를 했다.
