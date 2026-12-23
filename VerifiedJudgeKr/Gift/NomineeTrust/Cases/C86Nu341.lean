import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1987-03-24 선고 86누341 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-03-24_86누341.md` (sha256 `307f3752a123a369…`).
문장 대장: `docs/gift45/ledger/86누341.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C86Nu341

namespace I1

/-!
## 쟁점 86누341-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s9] 원문: "이 사건 골프회원권이 상속세법 제32조의2 제1항에 규정한 권리의 이전이나 그 행사에 등기등을 요하는 재산에 해당하지 않는다고 한 결론은 정당하고"

이 판결이 스스로 세운 법리로 증명함: target_legal_registry
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s9] 원문: "이 사건 골프회원권" -/
  f3 : w.asset = .contractualClaim

theorem holding (w : World) (hf : Findings w) : ¬ NameLent w := by
  intro h
  have ht := h.2.1
  simp [Target, hf.f3] at ht

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .contractualClaim }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C86Nu341
