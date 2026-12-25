import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2026-09-02 선고 2026두30077 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-09-02_2026두30077.md` (sha256 `73bddcb26ee37983…`).
문장 대장: `docs/cit40/ledger/2026두30077.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2026Du30077

namespace I6

/-!
## 쟁점 2026두30077-6 — 검증용(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (no_facts): 약정 상환일은 원심 2022누35123 a92의 4회 분납금 약정일(2011. 12. 31.)로 있으나 2011 사업연도의 개시일·종료일이 대법원·원심 전문에 없다(제1심 2018구합55005 파일 없음). 역년으로 보지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "분납금액 관련 연부이자" -/
  f1 : w.item = Item.interest
  /-- [s38] 원문: "원고의 2011 사업연도 익금에 산입한" -/
  f2 : w.disp = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.interest
    disp := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I6

namespace I7

/-!
## 쟁점 2026두30077-7 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다

**미증명** (court_undetermined): 해제의 적법성과 연부이자 실현에 미친 영향을 심리하라며 환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s46] 원문: "2013. 7. 1. PFV의 귀책사유로 자동 해제되었다는 취지의 민사판결이 확정" -/
  f1 : ∃ c, w.cancelled = some c
  /-- [s38] 원문: "분납금액 관련 연부이자" -/
  f2 : w.item = Item.interest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.interest
    cancelled := some 20130701 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I7

end VJK.CIT.Timing.Cases.C2026Du30077
