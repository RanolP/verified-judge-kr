import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2004-09-23 선고 2003두6870 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-09-23_2003두6870.md` (sha256 `086d1bad27f41c97…`).
문장 대장: `docs/cit40/ledger/2003두6870.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2003Du6870

namespace I2

/-!
## 쟁점 2003두6870-2 — 보정용

법원의 결론: 처분(귀속 판단)이 적법하다
[s13] 원문: "1998 사업년도의 손금에 산입할 것이 아니라"

**미증명** (rule_gap): 전기오류수정손익은 기업회계를 배제하는 규칙(구 시행령 제37조의2①5호)과 가공채권 정리손실의 귀속 규칙이 없다. 1998 사업연도의 기간도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1998 사업연도에 그 채권 상당액을 장부상 소멸시키고 대손금으로 처리한 것" -/
  f1 : w.item = .lossClaim
  /-- [s8] 원문: "피고가 이를 손금불산입한 것" -/
  f2 : w.disp = false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .lossClaim
    disp := false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Timing.Cases.C2003Du6870
