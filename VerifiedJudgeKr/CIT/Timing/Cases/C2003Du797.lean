import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2005-05-26 선고 2003두797 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-05-26_2003두797.md` (sha256 `f41ba10225d40596…`).
문장 대장: `docs/cit40/ledger/2003두797.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2003Du797

namespace I1

/-!
## 쟁점 2003두797-1 — 보정용

법원의 결론: 처분(귀속 판단)이 적법하다
[s12] 원문: "법리를 오해하였거나 심리미진으로 판결에 영향을 미친 위법이 있다"

**미증명** (no_facts): 각 사업연도의 기간과 지연이자의 약정 지급일이 판결문에 없다(원금 완제기일만 있다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "이 사건 처분을 한 사실" -/
  f1 : w.disp = true
  /-- [s7] 원문: "매매잔대금에 대한 지연이자를 익금으로 계상" -/
  f2 : w.item = .interest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disp := true
    item := .interest }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C2003Du797
