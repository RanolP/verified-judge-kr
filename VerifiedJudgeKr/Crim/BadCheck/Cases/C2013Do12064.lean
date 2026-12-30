import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2014-01-23 선고 2013도12064 (사기·무고·부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_2014-01-23_2013도12064.md` (sha256 `8393e4317c359ee0…`).
문장 대장: `docs/badcheck2/ledger/2013도12064.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2013Do12064

namespace I1

/-!
## 쟁점 2013도12064-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s27] 원문: "필요한 심리를 다하지 않은 위법이 있고"

**미증명** (court_undetermined): 대법원은 정당한 액면금 보충권의 범위를 심리하여 그 범위에서 책임을 물었어야 한다며 파기환송했다. 보충권의 범위는 정하지 않았다(500만 원 이하라는 것은 관련자의 주장과 변경된 공소사실이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표 단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s26] 원문: "위 백지 당좌수표의 액면금 5,500만 원이" -/
  f2 : w.amount = some 55000000
  /-- [s26] 원문: "위 백지 당좌수표의 액면금" -/
  f3 : w.amountBlank = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    amount := some 55000000
    amountBlank := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C2013Do12064
