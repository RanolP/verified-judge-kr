import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2019-03-14 선고 2018다281159 (채무부존재확인)

원문: precedent-kr `민사/대법원/대법원_2019-03-14_2018다281159.md` (sha256 `8f9f8a35e9d60831…`).
문장 대장: `docs/rehab152/ledger/2018다281159.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2018Da281159

namespace I1

/-!
## 쟁점 2018다281159-1 — 보정용

법원의 결론: 인가결정으로 실권(면책)되었다
[s21] 원문: "위 면책된 회생채권의 존부나 효력이 다투어지고"

**미증명** (no_facts): 하자가 개시 전에 발생했다는 인정이 없다. 2013. 11. 22.경부터 하자보수를 요청했다는 사실(s14)뿐이고, 원심은 채무가 존재하지 않더라도 결론이 같다고 했다(s18). 신고도 신고기간 안에 하지 않았다고만 하여(s17) 그 뒤 심리 관계인집회 전까지 신고가 없었다는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "2017. 1. 26. 원고에 대한 회생절차가 개시되고" -/
  f1 : w.commence = some 20170126
  /-- [s16] 원문: "회생계획인가결정을 거쳐" -/
  f2 : w.confirmed = some true
  /-- [s17] 원문: "하자보수에 갈음하는 손해배상채권 및 하자로 인한 손해배상채권" -/
  f3 : w.cause = some .defect
  /-- [s17] 원문: "회생채권 신고기간 내에 원고에 대한 하자보수에 갈음하는 손해배상채권 및 하자로 인한 손해배상채권에 관하여 채권신고를 한 바 없고" -/
  f4 : w.filedInPeriod = some false
  /-- [s17] 원문: "그 각 손해배상채권이 회생채권자 목록에 기재되지 않은 채" -/
  f5 : w.listed = some false
  /-- [s16] 원문: "2018. 5. 24. 회생절차가 종결되었다" -/
  f6 : w.terminatedOn = some 20180524

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    commence := some 20170126
    confirmed := some true
    cause := some .defect
    filedInPeriod := some false
    listed := some false
    terminatedOn := some 20180524 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2018Da281159
