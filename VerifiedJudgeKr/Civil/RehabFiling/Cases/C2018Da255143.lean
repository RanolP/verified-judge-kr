import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2021-01-14 선고 2018다255143 (보증금)

원문: precedent-kr `민사/대법원/대법원_2021-01-14_2018다255143.md` (sha256 `1f57f5475035fa32…`).
문장 대장: `docs/rehab152/ledger/2018다255143.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2018Da255143

namespace I1

/-!
## 쟁점 2018다255143-1 — 보정용

법원의 결론: 공익채권이다
[s24] 원문: "채무자회생법 제179조 제1항 제7호에서 정한 공익채권에 해당한다"

**미증명** (other): 순환. 이 사건의 다툼은 보증금반환채권이 물품대금채권과 이행·존속상 견련성을 갖는지(reciprocal) 하나이고, 이를 판단 전제로 받으면 결론을 그대로 받는 것이 된다. 규칙에는 보증금의 충당 약정(s21)에서 견련성을 끌어내는 길이 없다. 또 개시 당시 쌍방이 모두 이행을 완료하지 않았다는 것과 관리인이 이행을 선택했다는 것을 직접 말하는 구절도 없다(s18은 물품을 계속 공급하기로 협의하였다고만 한다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "채무자회생법 제179조 제1항 제7호" -/
  f1 : w.act = .drba
  /-- [s16] 원문: "피고는 2014. 9. 25. 서울중앙지방법원 2014회합169호로 회생절차개시 신청을 하였다" -/
  f2 : w.petition = some 20140925
  /-- [s17] 원문: "위 법원은 피고에 대하여 2014. 11. 3. 회생절차개시와" -/
  f3 : w.commence = some 20141103
  /-- [s17] 원문: "2015. 4. 22. 회생계획인가 결정을 하였다가" -/
  f4 : w.confirmed = some true
  /-- [s17] 원문: "2016. 6. 29. 회생절차종결 결정을 하였다" -/
  f5 : w.terminatedOn = some 20160629

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    petition := some 20140925
    commence := some 20141103
    confirmed := some true
    terminatedOn := some 20160629 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2018Da255143
