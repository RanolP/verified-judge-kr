import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2017-06-29 선고 2017다207352 (구상금)

원문: precedent-kr `민사/대법원/대법원_2017-06-29_2017다207352.md` (sha256 `5c359d378b955a4b…`).
문장 대장: `docs/rehab152/ledger/2017다207352.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2017Da207352

namespace I1

/-!
## 쟁점 2017다207352-1 — 보정용

법원의 결론: 공익채권이다
[s9] 원문: "채무자회생법 제179조 제1항 제5호의 공익채권에 해당한다고 판단하였다"

**미증명** (other): 순환. 이 사건의 다툼은 구상금채권이 관리인이 개시 후 맺은 2차 보증보험계약으로 생겼는지(fromTrusteeAct), 아니면 주요한 발생 원인이 개시 전의 1차 계약에 있었는지이다. fromTrusteeAct를 판단 전제로 받으면 결론을 그대로 받는 것이 된다. 규칙에는 보험기간·가입금액의 변경, 보험사고의 시기 같은 사실에서 이를 끌어내는 길이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "채무자회생법 제179조 제1항 제5호" -/
  f1 : w.act = .drba
  /-- [s9] 원문: "피고에 대한 회생절차가 개시되자, 피고의 관리인이 보증시공위탁계약의 이행을 선택하면서 회생법원으로부터 신규 계약보증서 발급에 관한 허가를 받아 2차 보증보험계약을 체결한 점" -/
  f2 : w.trusteeActAfter = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    trusteeActAfter := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2017Da207352
