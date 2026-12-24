import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 2002-06-14 선고 2001두4573 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-06-14_2001두4573.md` (sha256 `febe09f201828dc9…`).
문장 대장: `docs/pit88/ledger/2001두4573.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C2001Du4573

namespace I1

/-!
## 쟁점 2001두4573-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s27] 원문: "다시 심리·판단케 하기 위하여"

**미증명** (court_undetermined): 위자료·양육비 액수를 정해 다시 심리하라고 파기환송했다.
-/

end I1

namespace I2

/-!
## 쟁점 2001두4573-2 — 보정용

법원의 결론: 과세대상인 양도가 아니다
[s6] 원문: "나머지 상고를 기각한다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "그 소유권이 소외 1에게 이전된 것은 재산분할에 의한 것" -/
  f1 : w.form = some .propertyDivision

theorem holding (w : World) (hf : Findings w) : w.excessSettled = false → ¬ Transfer w := by
  intro h; simp [Transfer, TransferPre2011, TransferMet, InScope, Onerous, BurdenedDebtPart, Undone, VoidDefeats, TrustDefeats, h, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := some .propertyDivision }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Transfer.Cases.C2001Du4573
