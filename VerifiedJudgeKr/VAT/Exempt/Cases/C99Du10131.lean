import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2001-11-27 선고 99두10131 (법인세등및부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-11-27_99두10131.md` (sha256 `a60ff69222d2cf96…`).
문장 대장: `docs/vat26/ledger/99두10131.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C99Du10131

namespace I1

/-!
## 쟁점 99두10131-1 — 보정용

법원의 결론: 면세 대상이 아니다
[s10] 원문: "부가가치세가 면제되지 아니한다고 판단하였는바"

**미증명** (rule_gap): 파견·기술 용역이 재화 공급에 부수되는지가 곧 다툼이다. '그에 부수하여'라는 표현은 다툼이 된 성격 규정이라 전제로 받지 않았고, 부수 여부를 원자 사실에서 정하는 기준이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "재화를 11,983,930,368원에 공급하는 한편" -/
  f1 : w.suppliesMain = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.necessarilyIncidental → ¬ QualifiedTechBusiness w := by
  intro h hq
  exact hq.2.2.1 ⟨hf.f1, Or.inl h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suppliesMain := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C99Du10131
