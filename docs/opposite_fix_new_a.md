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
