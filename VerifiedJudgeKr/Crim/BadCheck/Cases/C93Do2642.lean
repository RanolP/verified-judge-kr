import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1994-03-08 선고 93도2642 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1994-03-08_93도2642.md` (sha256 `22c09f18305dc2be…`).
문장 대장: `docs/badcheck2/ledger/93도2642.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C93Do2642

namespace I1

/-!
## 쟁점 93도2642-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s16] 원문: "공소를 제기할 수 없는 사안을 유죄로 처단한 것인지에 대하여 더 심리판단할 여지가 있게 되었고"

**미증명** (court_undetermined): 법원은 수표들이 공소제기 전에 회수되었음을 엿볼 수 있다고만 하고, 공소를 제기할 수 없는 사안인지 더 심리하라며 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "1993.12.10. 공포시행된 법률 제4587호" -/
  f1 : w.barInForceAtRuling = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    barInForceAtRuling := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C93Do2642
