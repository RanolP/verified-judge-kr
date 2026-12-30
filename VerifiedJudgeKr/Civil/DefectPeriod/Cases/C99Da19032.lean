import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대법원 1999-09-21 선고 99다19032 (하자보수비)

원문: precedent-kr `민사/대법원/대법원_1999-09-21_99다19032.md` (sha256 `750291bb27edd69c…`).
문장 대장: `docs/sale573/ledger/99다19032.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C99Da19032

namespace I1

/-!
## 쟁점 99다19032-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s11] 원문: "민법 제672조의 법리를 오해하였거나 필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 파기환송. 피고가 하자를 알고 고지하지 않았다는 점은 원고의 주장(s8)과 "알고 … 고지하지 않은 이상"이라는 조건(s10)으로만 나오고 인정사실이 없으며, 대법원은 담보책임 면제가 신의칙에 "위배된다고 볼 여지가 있다"고 하고 심리미진을 함께 들었다. 그래서 w.concealed를 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "이 사건 아파트 300세대의 건축공사를 피고에게 도급주어 시공케하는 도급계약을 체결" -/
  f1 : w.basis = some .work
  /-- [s6] 원문: "이 사건 아파트 300세대의 건축공사" -/
  f2 : w.workKind = some .structure_
  /-- [s6] 원문: "피고의 하자담보책임기간을 준공검사일로부터 2년 간으로 약정한 사실" -/
  f3 : w.clause = some (.liability 24)
  /-- [s6] 원문: "피고는 1989. 3. 5. 위 아파트의 건축공사를 완공하고 준공검사를 마쳤는데" -/
  f4 : w.finished = onDay 19890305
  /-- [s10] 원문: "하자로 인한 손해가 약정담보책임기간이 경과한 후에 발생하였다는 점" -/
  f6 : w.lossAfterClause = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "위와 같은 시공상의 하자는 외부에서 쉽게 발견할 수 없는 것이고" -/
  a1 : w.hidden = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.concealed = some true → ¬ ClauseLapsed w := by
  intro h
  exact not_clauseLapsed_of_barred w ⟨h, ha.a1, hf.f6⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .work
    workKind := some .structure_
    clause := some (.liability 24)
    finished := onDay 19890305
    hidden := some true
    lossAfterClause := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C99Da19032
