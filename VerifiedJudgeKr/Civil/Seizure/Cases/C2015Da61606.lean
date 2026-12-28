import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2018-12-27 선고 2015다61606 (추심금)

원문: precedent-kr `민사/대법원/대법원_2018-12-27_2015다61606.md` (sha256 `d4c9bccd5be558f9…`).
문장 대장: `docs/seiz246/ledger/2015다61606.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2015Da61606

namespace I1

/-!
## 쟁점 2015다61606-1 — 검증용(사후 검증)

법원의 결론: 압류금지채권이 아니다
[s40] 원문: "압류가 금지되는 ‘보장성보험’에 해당하지 않는다"

**미증명** (rule_gap): 규칙은 보장성보험이면 압류금지라는 쪽만 담고, 만기환급금이 납입보험료 총액을 넘는 저축성보험이면 압류금지채권이 아니라는 쪽(s26)과 주된 성격에 따른 예외(s27)를 담지 않는다. NotExempt를 세우는 보험 조항이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "소외인이 피고에 대하여 가지는 보험금 또는 환급금 청구권 중 24,000,000원에 이르기까지의 돈에 대한 압류 및 추심명령을 하였다" -/
  f1 : w.kind = some .insurance
  /-- [s33] 원문: "전주지방법원 정읍지원은 2014. 1. 13. 원고의 신청에 따라" -/
  f2 : w.ordered = some 20140113
  /-- [s33] 원문: "24,000,000원에 이르기까지의 돈에 대한 압류 및 추심명령을 하였다" -/
  f3 : w.seized = some 24000000
  /-- [s34] 원문: "보험계약에 대한 해지의 내용이 담긴 위 추심명령은 2014. 1. 15. 피고에게 송달되었다" -/
  f4 : w.creditorSurrender = some true
  /-- [s34] 원문: "위 추심명령은 2014. 1. 15. 피고에게 송달되었다" -/
  f5 : w.servedOn = some 20140115
  /-- [s33] 원문: "압류 및 추심명령을 하였다" -/
  f6 : w.order = some .collect

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .insurance
    ordered := some 20140113
    seized := some 24000000
    creditorSurrender := some true
    servedOn := some 20140115
    order := some .collect }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2015Da61606
