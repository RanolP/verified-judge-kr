import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2024-06-13 선고 2023두63079 (예금채권압류처분무효확인[회생채권인 조세채권에 관하여 실권의 예외 법리가 인정되는지 여부가 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2024-06-13_2023두63079.md` (sha256 `491773d68b658541…`).
문장 대장: `docs/rehab152/ledger/2023두63079.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2023Du63079

namespace I1

/-!
## 쟁점 2023두63079-1 — 보정용

법원의 결론: 실권되지 않았다
[s28] 원문: "피고의 이 사건 조세채권은 회생계획 인가결정으로 실권되지 않았다고 보아야 한다"

이 판결이 스스로 세운 법리로 증명함: due_process_tax, knew_contested
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "채무자회생법 제40조 제1항 제3호에 따르면" -/
  f1 : w.act = .drba
  /-- [s11] 원문: "원고는 2021. 5. 10. 서울회생법원 2021회단100029호로 회생절차 개시결정을 받았고" -/
  f2 : w.commence = some 20210510
  /-- [s12] 원문: "회생계획 인가결정을 받았고" -/
  f3 : w.confirmed = some true
  /-- [s9] 원문: "종합소득세 합계 254,826,160원" -/
  f4 : w.tax = true
  /-- [s14] 원문: "회생채권자 목록을 제출하면서 이 사건 조세채권을 기재하지 않았고" -/
  f5 : w.listed = some false
  /-- [s29] 원문: "피고가 이 사건 회생절차에 관하여 알았을 때는 이미 회생절차가 종결한 상태였으므로" -/
  f6 : w.unaware = some true
  /-- [s17] 원문: "2022. 8. 18. 서울회생법원에 회생채권신고서를 제출하였다" -/
  f7 : w.filedOn = some 20220818
  /-- [s11] 원문: "이 사건 회생절차에서 관리인으로 간주되었다" -/
  f8 : w.managerSelf = some true
  /-- [s10] 원문: "이의신청, 고충민원 등을 제기하였고, 2017. 10. 24. 동작세무서를 방문하여 체납내역 등을 확인하는 증명서를 발급받았다" -/
  f9 : w.claimContested = some true

theorem holding (w : World) (hf : Findings w) : ¬ Forfeited w := by
  exact not_forfeited_of_dueProcess w ⟨hf.f1, hf.f6, Or.inr ⟨hf.f8, hf.f9⟩, hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .drba
    commence := some 20210510
    confirmed := some true
    tax := true
    listed := some false
    unaware := some true
    filedOn := some 20220818
    managerSelf := some true
    claimContested := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2023Du63079
