import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 1997-11-14 선고 97누195 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-11-14_97누195.md` (sha256 `2a5d9a669ec4bc34…`).
문장 대장: `docs/cit52/ledger/97누195.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C97Nu195

namespace I1

/-!
## 쟁점 97누195-1 — hold-out(사후 검증)

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s17] 원문: "원고 회사의 이 사건 주식 양도는 저가양도에 해당하지 아니한다고 판단하였다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "우성산업은 같은 해 9. 20. 우성타이어에게 위 주식 중 3,332,000주를 1주당 금 4,400원씩에 양도하였다가" -/
  f1 : w.form = .transfer
  /-- [s16] 원문: "같은 해 12. 17. 그 양도가액을 1주당 금 1,495원으로 감액한 사실" -/
  f2 : w.price = 1495
  /-- [s16] 원문: "그 보유주식으로서 비상장주식인 430만주 전부" -/
  f3 : w.asset = .unlistedShare
  /-- [s17] 원문: "상속세법시행령 제5조 소정의 유가증권 평가에 관한 규정에 의하여 평가한 가액인 1주당 금 1,412원" -/
  f4 : w.supplementary = some 1412
  /-- [s16] 원문: "위 주식 중 3,332,000주를" -/
  f5 : w.qty = 3332000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "이 사건 주식의 시가는 불분명한 경우에 해당되고" -/
  a1 : ∀ c, ¬ ComparableOk w c
  /-- [s17] 원문: "상속세법시행령 제5조 소정의 유가증권 평가에 관한 규정에 의하여 평가한 가액인 1주당 금 1,412원을 기준으로 저가양도 여부를 가려야 할 것" -/
  a2 : Market w 1412

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Denied w := by
  apply not_denied_of_not_type
  intro ht
  simp only [TypeMet, hf.f1] at ht
  obtain ⟨m, hm, hlt, _⟩ := ht
  rw [hf.f2] at hlt
  have h0 := ha.a2
  generalize hk : (1412 : Int) = k at h0
  cases hm with
  | comparable c hc => exact ha.a1 c hc
  | listedClose v h1 h2 h3 => rw [hf.f3] at h1; cases h1
  | listedCloseControl v h1 => rw [hf.f3] at h1; cases h1
  | appraisal v h1 h2 h3 =>
    cases h0 with
    | comparable c hc => exact ha.a1 c hc
    | listedClose _ g _ _ => rw [hf.f3] at g; cases g
    | listedCloseControl _ g _ _ _ _ _ => rw [hf.f3] at g; cases g
    | appraisal _ _ _ g => rw [g] at h3; cases h3; omega
    | appraisalAvg _ _ _ _ g _ _ _ => rw [g] at h3; cases h3
    | supplementary _ _ g _ _ =>
      rcases g with g | g
      · rw [g] at h3; cases h3
      · exact g h2
    | rate _ g _ => simp [hf.f1] at g
  | appraisalAvg v₁ v₂ h1 h2 h3 =>
    cases h0 with
    | comparable c hc => exact ha.a1 c hc
    | listedClose _ g _ _ => rw [hf.f3] at g; cases g
    | listedCloseControl _ g _ _ _ _ _ => rw [hf.f3] at g; cases g
    | appraisal _ _ _ g => rw [g] at h3; cases h3
    | appraisalAvg _ _ _ _ g _ _ _ => rw [g] at h3; cases h3; omega
    | supplementary _ _ g _ _ =>
      rcases g with g | g
      · rw [g] at h3; cases h3
      · exact g h2
    | rate _ g _ => simp [hf.f1] at g
  | supplementary v h1 h2 h3 h4 =>
    rw [hf.f4] at h3
    cases h3
    omega
  | rate r h1 h2 => simp [hf.f1] at h1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .transfer
    price := 1495
    qty := 3332000
    asset := .unlistedShare
    supplementary := some 1412
    supplementaryLawful := True }

theorem consistent : Findings model ∧ Assessments model := by
  have hc : ∀ c, ¬ ComparableOk model c := by
    intro c h
    simp [ComparableOk, model, World.base] at h
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl⟩, ⟨hc, .supplementary 1412 hc (Or.inl rfl) rfl trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C97Nu195
