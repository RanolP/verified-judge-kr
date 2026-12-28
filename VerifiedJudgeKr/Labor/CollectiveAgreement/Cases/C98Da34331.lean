import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2000-05-26 선고 98다34331 (임금)

원문: precedent-kr `민사/대법원/대법원_2000-05-26_98다34331.md` (sha256 `5ab71d6fe4ed450a…`).
문장 대장: `docs/cba32/ledger/98다34331.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C98Da34331

namespace I1

/-!
## 쟁점 98다34331-1 — 보정용

법원의 결론: 직장폐쇄가 정당하지 않다
[s12] 원문: "원심의 위와 같은 판단은 앞서 본 법리에 따른 것으로서 정당하고"

**미증명** (other): 순환: 직장폐쇄가 방어수단으로 상당한지(defensive = some false)가 상고이유로 다툰 점 자체다. 준법투쟁 3일 만의 단행, 수입 감소의 정도 등 사실에서 상당성 결여를 끌어내는 규칙은 없다. 쟁의행위 개시 뒤의 직장폐쇄여서 Preemptive로도 가지 못하고, 복귀 의사 뒤의 변질(Turned)은 이 판결의 이유가 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "노조가 위 준법투쟁에 돌입할 당시인 1995. 8. 17." -/
  f1 : w.actionStart = some 19950817
  /-- [s11] 원문: "같은 해 8월 19일 위 노동위원회 등에 회사수입금 저하를 이유로 직장폐쇄신고를 한 후 같은 달 20일 04:00경부터 비노조원이 운행하는 차량 5대를 제외한 피고 회사 소속 차량 46대의 운행을 중지하여 노조원 전원에 대한 직장폐쇄를 단행한 사실" -/
  f2 : w.lockoutOn = some 19950820
  /-- [s11] 원문: "원고들에 대한 직장폐쇄 기간 동안의 임금지급 의무" -/
  f3 : w.lockoutWage = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actionStart := some 19950817
    lockoutOn := some 19950820
    lockoutWage := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C98Da34331
