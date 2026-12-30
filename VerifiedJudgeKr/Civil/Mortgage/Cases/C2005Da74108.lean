import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2006-04-28 선고 2005다74108 (소유권이전등기말소)

원문: precedent-kr `민사/대법원/대법원_2006-04-28_2005다74108.md` (sha256 `1a46c43844b5658c…`).
문장 대장: `docs/mort360/ledger/2005다74108.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2005Da74108

namespace I1

/-!
## 쟁점 2005다74108-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s16] 원문: "원심 변론종결 당시 이 사건 근저당권의 피담보채무가 확정되었는지의 여부, 결산기나 존속기간의 미도래로 확정되지 않았다면 위 법리에 따라 소유권자가 계약을 해제 또는 해지할 수 있었는지의 여부 및 그에 따른 피담보채무액은 얼마인지의 여부 등을 심리하여 따져 본 다음"

**미증명** (court_undetermined): 피담보채무가 확정되었는지와 확정된 채무액을 더 심리하라고 파기환송했다. 존속기간·결산기, 확정사유, 채무액의 인정사실도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 근저당권설정등기를 마침" -/
  f1 : w.kind = some .keun
  /-- [s8] 원문: "채권최고액인 141,600,000원" -/
  f2 : w.maxAmount = some 141600000

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .keun
    maxAmount := some 141600000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C2005Da74108
