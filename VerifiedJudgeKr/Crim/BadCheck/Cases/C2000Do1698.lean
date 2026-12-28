import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2001-06-29 선고 2000도1698 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_2001-06-29_2000도1698.md` (sha256 `ec6023b6a666c188…`).
문장 대장: `docs/badcheck2/ledger/2000도1698.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2000Do1698

namespace I1

/-!
## 쟁점 2000도1698-1 — 보정용

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s12] 원문: "금 2억 1,880만 원에 대하여 피고인들을 유죄로 인정한 원심 판단은 수긍이 가고"

**미증명** (no_facts): 순환: 다툰 점인 미제시 신뢰의 정당한 이유 유무와 보충권 범위 안이라는 평가(overPart의 부정)를 전제로 받지 않았다. 그 밖에 제시기간 준수, 지급거절 사유, 예견에 관한 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s9] 원문: "채무원리금 전부를 담보하기 위해 교부된 것으로서" -/
  f2 : w.act = some .delivered
  /-- [s12] 원문: "이 사건 백지수표의 금액란에 보충권을 행사할 때" -/
  f3 : w.amountBlank = some true
  /-- [s12] 원문: "백지보충 당시 이 사건 각 소비대차계약상의 채무원리금의 합계액인 금 2억 1,880만 원" -/
  f4 : w.authorityMax = some 218800000
  /-- [s12] 원문: "금 2억 1,880만 원에 대하여 피고인들을 유죄로 인정한" -/
  f5 : w.amount = some 218800000

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .dishonor
    act := some .delivered
    amountBlank := some true
    authorityMax := some 218800000
    amount := some 218800000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C2000Do1698
