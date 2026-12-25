import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2003-12-11 선고 2002두7227 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-12-11_2002두7227.md` (sha256 `4b0e8c0c42633a1a…`).
문장 대장: `docs/cit40/ledger/2002두7227.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2002Du7227

namespace I1

/-!
## 쟁점 2002두7227-1 — 보정용

법원의 결론: 처분(귀속 판단)이 적법하다
[s9] 원문: "법리를 오해하여 판결 결과에 영향을 미친 위법이 있다"

**미증명** (no_facts): 인정이자의 발생일과 사업연도(1998)의 기간이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "이 사건 인정이자를 익금에 산입하는 것" -/
  f1 : w.disp = true
  /-- [s7] 원문: "이 사건 인정이자를 익금에 산입" -/
  f2 : w.item = .claim

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disp := true
    item := .claim }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C2002Du7227
