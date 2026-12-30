import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2004-06-11 선고 2003도6631 (폭력행위등처벌에관한법률위반·부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_2004-06-11_2003도6631.md` (sha256 `100d43674d910872…`).
문장 대장: `docs/badcheck2/ledger/2003도6631.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2003Do6631

namespace I1

/-!
## 쟁점 2003도6631-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s16] 원문: "원심판결에는 심리를 제대로 하지 아니한 채 채증법칙을 위배하여 사실을 오인하거나 '부정수표의 발행'에 관한 법리를 오해한 위법이 있고"

**미증명** (court_undetermined): 실제 발행이 거래정지처분 뒤라고 단정하기 어렵다고 하여 파기환송했다. 실제 발행일을 인정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제1항" -/
  f1 : w.charge = .illegal

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .illegal }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C2003Do6631
