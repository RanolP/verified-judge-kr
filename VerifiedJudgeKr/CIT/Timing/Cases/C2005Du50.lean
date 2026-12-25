import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2006-09-08 선고 2005두50 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-09-08_2005두50.md` (sha256 `fefb4fc43494e3c9…`).
문장 대장: `docs/cit40/ledger/2005두50.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2005Du50

namespace I3

/-!
## 쟁점 2005두50-3 — 보정용

법원의 결론: 처분(귀속 판단)이 위법하다
[s33] 원문: "법리를 오해하여 판결 결과에 영향을 미친 위법이 있다"

**미증명** (no_facts): 정산일(약정지급일)의 날짜와 1997 사업연도의 기간이 없다. '정산 전'이라는 것만으로는 기준일을 정할 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "이 사건 선납금이자를 1997 사업연도의 익금에 산입한 피고의 처분" -/
  f1 : w.disp = true
  /-- [s32] 원문: "비영업대금의 이익인 그 때까지의 선납금이자를 택지공급대금으로 대체하는 방법으로 부산직할시와 정산할 수 있을 뿐" -/
  f2 : w.item = .interest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disp := true
    item := .interest }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT.Timing.Cases.C2005Du50
