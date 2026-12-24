import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2024-11-20 선고 2022두47629 (법인세부과처분취소[법인세법상 가집행선고부 승소판결에 따라 지급받은 수용보상금의 익금 귀속시기가 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2024-11-20_2022두47629.md` (sha256 `ee1f01e6780ea162…`).
문장 대장: `docs/cit40/ledger/2022두47629.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2022Du47629

namespace I1

/-!
## 쟁점 2022두47629-1 — 검증용(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다

**미증명** (no_facts): 2014 사업연도의 개시일·종료일이 판결문에 없다. 기준일(수령일)까지만 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "수용보상금 증액청구의 소" -/
  f1 : w.item = Item.claim
  /-- [s10] 원문: "원고는 2010. 7. 19. 이의를 유보하고 위 공탁금을 수령하였다" -/
  f2 : w.provisionalReceived = some 20100719
  /-- [s17] 원문: "2014 사업연도 법인세 456,709,480원(가산세 포함)을 경정·고지" -/
  f3 : w.disp = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Ref w 20100719 := by
  exact Ref.provisional _ hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.claim
    provisionalReceived := some 20100719
    disp := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C2022Du47629
