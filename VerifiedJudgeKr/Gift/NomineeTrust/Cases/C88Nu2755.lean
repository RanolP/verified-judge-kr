import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1988-06-14 선고 88누2755 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-06-14_88누2755.md` (sha256 `307df8b282c6cda1…`).
문장 대장: `docs/gift45/ledger/88누2755.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C88Nu2755

namespace I1

/-!
## 쟁점 88누2755-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s12] 원문: "등기 등을 요하는 재산에 해당하지 아니한다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: target_legal_registry
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "판시 아파트당첨권이" -/
  f1 : w.asset = .contractualClaim

theorem holding (w : World) (hf : Findings w) : ¬ NameLent w := by
  intro h
  have ht := h.2.1
  simp [Target, hf.f1] at ht

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .contractualClaim }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C88Nu2755
