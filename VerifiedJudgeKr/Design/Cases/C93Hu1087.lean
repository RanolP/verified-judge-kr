import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 1993-12-28 선고 93후1087 (거절사정)

원문: precedent-kr `특허/대법원/대법원_1993-12-28_93후1087.md` (sha256 `817edbf79f661417…`).
문장 대장: `docs/design33/ledger/93후1087.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C93Hu1087

namespace I1

/-!
## 쟁점 93후1087-1 — 보정용

법원의 결론: 등록요건을 갖추지 못했다(거절·무효 사유가 있다)
[s12] 원문: "인용의장은 먼저 출원을 한 의장으로서의 지위를 잃지 않는다고 할 것이고"

**미증명** (vocab_gap): 순환: 선출원에 걸린다는 결론은 두 의장이 유사하다는 평가(similar)를 받아야 선다. 유사 여부는 상고이유 제2점에서 다투었으므로 전제로 받지 않았다. 날짜가 앞선다는 점과 거절이 확정된 선출원도 지위를 잃지 않는다는 점은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "출원인이 1991.4.15. 출원하여" -/
  f1 : w.filed = some 19910415
  /-- [s8] 원문: "1985.3.12. 의장등록출원 85-3165호로 출원된 인용의장" -/
  f2 : w.earlierFiled = some 19850312
  /-- [s12] 원문: "그 의장등록출원인이 거절사정에 대하여 항고심판을 청구하지 아니하였음이 인정될 뿐" -/
  f3 : w.earlierStatus = some .refused
  /-- [s12] 원문: "먼저 출원을 한 의장으로서의 지위를 잃게 될만한 사유가 있는 것으로는 보이지 아니하고" -/
  f4 : w.earlierNonEntitled = some false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.priority = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : EarlierDay w ∧ EarlierStands w := by
  refine ⟨⟨19910415, 19850312, hf.f1, hf.f2, by decide, ?_⟩, by simp [hf.f4], 19850312, hf.f2, ?_⟩
  · intro p hp
    simp [hf.f5] at hp
  · simp [hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 19910415
    earlierFiled := some 19850312
    earlierStatus := some .refused
    earlierNonEntitled := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 93후1087-2 — 보정용

법원의 결론: 먼저 한 출원이 선출원의 지위를 잃지 않는다
[s12] 원문: "인용의장은 먼저 출원을 한 의장으로서의 지위를 잃지 않는다고 할 것이고"

이 판결이 스스로 세운 법리로 증명함: refused_earlier
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1985.3.12. 의장등록출원 85-3165호로 출원된 인용의장" -/
  f2 : w.earlierFiled = some 19850312
  /-- [s12] 원문: "그 의장등록출원인이 거절사정에 대하여 항고심판을 청구하지 아니하였음이 인정될 뿐" -/
  f3 : w.earlierStatus = some .refused
  /-- [s12] 원문: "먼저 출원을 한 의장으로서의 지위를 잃게 될만한 사유가 있는 것으로는 보이지 아니하고" -/
  f4 : w.earlierNonEntitled = some false

theorem holding (w : World) (hf : Findings w) : EarlierStands w := by
  exact ⟨by simp [hf.f4], 19850312, hf.f2, by simp [hf.f3]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    earlierFiled := some 19850312
    earlierStatus := some .refused
    earlierNonEntitled := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Design.Cases.C93Hu1087
