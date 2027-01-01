import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1972-05-09 선고 72도570 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1972-05-09_72도570.md` (sha256 `b3d7f1e6d9cb4b25…`).
문장 대장: `docs/badcheck2/ledger/72도570.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C72Do570

namespace I1

/-!
## 쟁점 72도570-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s8] 원문: "위 범죄는 금융기관에 허위신고를 한때에 성립한다고함이 상당하다 할 것이므로 원판결이 이와 같은 견해에서 한 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: false_report_complete
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제4조" -/
  f1 : w.charge = .falseReport
  /-- [s7] 원문: "1966.3.11 서울 중부경찰서에 공소외인을 상대로 위 수표를 사기 당하였다는 내용의 고소장을 접수시키고 같은 날 위 고소장 부본을 첨부하여 해당은행에 수표금액의 지급을 면할 목적으로 사취계를 제출한 사실" -/
  f2 : w.actDate = some 19660311

theorem holding (w : World) (hf : Findings w) : ¬ Offense w := by
  intro h
  have i := h.1
  simp [InForce, ActSince, hf.f1, hf.f2] at i

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .falseReport
    actDate := some 19660311 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C72Do570
