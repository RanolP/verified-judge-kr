import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1985-06-25 선고 85누188 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-06-25_85누188.md` (sha256 `65fc3aac0e866a82…`).
문장 대장: `docs/pit88/ledger/85누188.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C85Nu188

namespace I1

/-!
## 쟁점 85누188-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s9] 원문: "원심의 위 조치는 정당하여 수긍"

이 판결이 스스로 세운 법리로 증명함: security_doc, security_return
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "그 담보로 위 소외 1이 제공하는 소외 2 소유의 이 사건 부동산에 관하여 원고 명의의 소유권이전등기를 경료하였다가 1982.8. 위 소외 1, 소외 2로부터 위 채무를 모두 변제받고는 이 사건 부동산의 등기명의를 원상회복하여 줌" -/
  f1 : w.form = some .securityReturn

theorem holding (w : World) (hf : Findings w) : ¬ Transfer w := by
  intro h; have h1 := h.1.2; simp [Onerous, hf.f1] at h1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := some .securityReturn }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C85Nu188
