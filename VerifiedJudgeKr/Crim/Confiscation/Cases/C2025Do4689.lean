import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2025-06-26 선고 2025도4689 (전자금융거래법위반·전기통신사업법위반·공전자기록등불실기재·불실기재공전자기록등행사·상법위반)

원문: precedent-kr `형사/대법원/대법원_2025-06-26_2025도4689.md` (sha256 `b86b1f04a3902186…`).
문장 대장: `docs/confisc48/ledger/2025도4689.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2025Do4689

namespace I1

/-!
## 쟁점 2025도4689-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 없다
[s19] 원문: "이를 몰수·추징할 수 없고, 위 범행들은 구 범죄수익은닉규제법 제2조 제1호 [별표]에 규정된 ‘중대범죄’에도 해당하지 아니하므로, 구 범죄수익은닉규제법에 따라 몰수·추징할 수도 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "범죄수익은닉규제법을 적용하여 피고인으로부터" -/
  f1 : w.basis = .poca
  /-- [s19] 원문: "전자금융거래법위반 범행은 범죄수익은닉규제법 시행 전 발생한 범죄이므로" -/
  f2 : ∃ d, w.crimeDate = some d ∧ d < 20220104
  /-- [s20] 원문: "전자금융거래법 위반 범행으로 취득한 범죄수익 31,500,000원" -/
  f4 : w.link = some .acquired

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "[별표]에 규정된 ‘중대범죄’에도 해당하지 아니하므로" -/
  a1 : w.predicate ≠ some .listed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Collectible w := by
  apply not_collectible_of_object
  obtain ⟨d, hd, hlt⟩ := hf.f2
  have hm : ¬ MajorCrime w := by
    have h3 := ha.a1
    cases hp : w.predicate with
    | none => simp [MajorCrime, hp]
    | some p =>
      cases p with
      | listed => exact absurd hp h3
      | heavy =>
        simp only [MajorCrime, hp, hd]
        exact Nat.not_le.mpr hlt
      | neither => simp [MajorCrime, hp]
  simp [ObjectOk, hf.f1, PocaObject, hm, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .poca
    crimeDate := some 20220103
    predicate := some .heavy
    link := some .acquired }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2025Do4689
