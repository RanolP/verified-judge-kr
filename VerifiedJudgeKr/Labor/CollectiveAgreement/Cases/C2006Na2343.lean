import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 부산지방법원 2006-09-01 선고 2006나2343 (임금)

원문: precedent-kr `민사/하급심/부산지방법원_2006-09-01_2006나2343.md` (sha256 `24b4188ebbbc4f61…`).
문장 대장: `docs/cba32/ledger/2006나2343.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2006Na2343

namespace I1

/-!
## 쟁점 2006나2343-1 — 검증용(사후 검증)

법원의 결론: 직장폐쇄가 정당하지 않다
[s39] 원문: "피고의 직장폐쇄는 정당성을 결여하였다"

**미증명** (other): 순환: 직장폐쇄가 방어수단으로 상당한지(defensive = some false)가 당사자가 다툰 점 자체다. 교섭 태도, 쟁의행위의 태양, 수신액 변동 등 사실에서 상당성 결여를 끌어내는 규칙은 없다. 법원은 복귀 의사 뒤의 변질이 아니라 개시부터 정당성이 없다고 보았고, 쟁의행위 개시 뒤의 직장폐쇄여서 Preemptive로도 가지 못한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "피고는 2004. 12. 20. 전체 조합원 11명 중 휴가를 사용했던 원고들 포함 9명의 조합원에 대하여 직장폐쇄를 실시하고" -/
  f1 : w.lockoutOn = some 20041220
  /-- [s19] 원문: "원고들이 피고에 의한 직장폐쇄기간(2004. 12. 20.부터 2005. 3. 8.까지) 동안 받지 못한 임금은 청구취지 기재 각 금액과 동일하다" -/
  f2 : w.lockoutWage = some true
  /-- [s29] 원문: "2004. 12. 21.부터 공문을 발송하여 업무에 복귀할 의사를 보이며" -/
  f3 : w.returnDeclared = some true
  /-- [s18] 원문: "2005. 3. 9. 직장폐쇄를 종료하였고" -/
  f4 : w.lockoutKept = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lockoutOn := some 20041220
    lockoutWage := some true
    returnDeclared := some true
    lockoutKept := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2006Na2343
