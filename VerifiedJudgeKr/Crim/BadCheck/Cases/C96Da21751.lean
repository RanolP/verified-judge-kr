import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1997-11-28 선고 96다21751 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_1997-11-28_96다21751.md` (sha256 `e83d3da060dd4ec4…`).
문장 대장: `docs/badcheck2/ledger/96다21751.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C96Da21751

namespace I1

/-!
## 쟁점 96다21751-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s15] 원문: "위와 같은 수표 발행행위는 수표의 위조에 해당한다고 하지 않을 수 없다"

**미증명** (other): 순환: 다툰 점이 권한 없는 발행이어서 위조인지인데, 그 근거인 "발행할 권한을 가지고 있지 아니함이 분명하므로"를 받으면 다툰 판단을 되풀이한다. 또 민사 판결이어서 제5조의 죄(고의)의 성립은 판단하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제5조" -/
  f1 : w.charge = .forgery

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .forgery }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C96Da21751
