import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2000-02-25 선고 98두1826 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-02-25_98두1826.md` (sha256 `24147af96fff3820…`).
문장 대장: `docs/cit40/ledger/98두1826.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C98Du1826

namespace I1

/-!
## 쟁점 98두1826-1 — 보정용

법원의 결론: 처분(귀속 판단)이 위법하다

**미증명** (rule_gap): 과세관청의 귀속 증명책임(증명이 없으면 그 사업연도 과세 불가)을 다루는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "그 채무면제익이 1993 사업연도에 귀속되었다고 하여 이를 익금에 산입" -/
  f1 : w.disp = true
  /-- [s8] 원문: "채권자들이 채권을 포기한 가공의 채무" -/
  f2 : w.item = Item.claim

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disp := true
    item := Item.claim }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C98Du1826
