import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 1992-12-22 선고 92누6211 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-12-22_92누6211.md` (sha256 `b70c4078a4d31315…`).
문장 대장: `docs/cit52/ledger/92누6211.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C92Nu6211

namespace I1

/-!
## 쟁점 92누6211-1 — hold-out(사후 검증)

법원의 결론: 부당행위계산으로 부인한다
[s9] 원문: "법인의 소득에 대한 조세의 부담을 부당히 감소시킨 경우에 해당하는 것으로 볼 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s8] 원문: "주성시멘트상사로부터 시멘트 97,374.59톤을 시멘트제조회사로부터의 구입가격보다 톤당 2,181.82원 높은 가격으로 구입한 사실" -/
  f3 : w.form = .purchase
  /-- [s8] 원문: "그 자신이 원고 회사의 주식 8.1%(1989년 현재)를 가진 주주이며" -/
  f4 : ∃ h : Holding, Tie.shareholder h ∈ w.tiesFromTaxpayer ∧ h.permille = some 81
  /-- [s8] 원문: "원고 회사 주식의 40.2%를 가지고 있는 대주주인 소외 2의 처임" -/
  f5 : ∃ h : Holding, Tie.shareholderRelative h ∈ w.tiesFromTaxpayer ∧ h.permille = some 402
  /-- [s8] 원문: "1989년 1년 동안 제조회사인 위 동양시멘트주식회사로부터는 계약물량보다도 48,200톤이나 적은 31,800톤만을 구입한 반면에 위 주성시멘트상사로부터는 계약물량보다도 많은 97,374.59톤을 구입한 사실" -/
  f6 : 19890101 ≤ w.actDate ∧ w.actDate ≤ 19891231
  /-- [s8] 원문: "시멘트 97,374.59톤을 시멘트제조회사로부터의 구입가격보다 톤당 2,181.82원 높은 가격으로 구입한 사실" -/
  f7 : ∃ c, c ∈ w.comparables ∧ c.amount < w.price

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "그보다 고가인 대리점판매가격으로 시멘트를 구입하였다면, 이는 경제적 합리성을 무시한 비정상적인 거래로서 법인세법 제20조, 같은법시행령 제46조 제2항 제4호 소정의 출자자로부터 자산을 시가를 초과하여 매입하여" -/
  a1 : ∀ c ∈ w.comparables, c.unrelated = true ∧ w.comparableFit c
  /-- [s9] 원문: "이는 경제적 합리성을 무시한 비정상적인 거래로서" -/
  a2 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  refine ⟨Or.inl ?_, ?_, ha.a2⟩
  · obtain ⟨h, hmem, hp⟩ := hf.f4
    exact ⟨.shareholder h, hmem, by simp [TieQualifies, NotSmall, hp]⟩
  · simp only [TypeMet, hf.f3]
    obtain ⟨c, hc, hlt⟩ := hf.f7
    exact Or.inl ⟨c.amount, .comparable c ⟨hc, (ha.a1 c hc).1, (ha.a1 c hc).2⟩, hlt, Or.inl (Or.inr (Nat.lt_of_le_of_lt hf.f6.2 (by decide)))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .purchase
    actDate := 19890101
    price := 2
    tiesFromTaxpayer := [.shareholder { permille := some 81 }, .shareholderRelative { permille := some 402 }]
    comparables := [{ amount := 1 }]
    comparableFit := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, ⟨{ permille := some 81 }, by simp [model, World.base], rfl⟩, ⟨{ permille := some 402 }, by simp [model, World.base], rfl⟩, by simp [model, World.base], ⟨{ amount := 1 }, by simp [model], by decide⟩⟩, ⟨?_, by simp [model, World.base]⟩⟩
  intro c hc
  simp [model] at hc
  simp [hc, model]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C92Nu6211
