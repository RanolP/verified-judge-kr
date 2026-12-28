import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1998-11-27 선고 96누13927 (도시계획시설결정처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1998-11-27_96누13927.md` (sha256 `fbad53ce72e444b3…`).
문장 대장: `docs/admappeal27/ledger/96누13927.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C96Nu13927

namespace I1

/-!
## 쟁점 96누13927-1 — 검증용(사후 검증)

법원의 결론: 심판청구가 청구기간을 지나 부적법하다
[s11] 원문: "원고의 행정심판청구는 그 청구기간이 이미 경과한 후에 제기된 것이어서 부적법하고"

이 판결이 스스로 세운 법리로 증명함: general_notice
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "1993. 12. 14. 이 사건 도시계획시설결정에 대한 행정심판청구를 한" -/
  f1 : w.filed = some 19931214
  /-- [s10] 원문: "피고는 1993. 8. 21. 이 사건 도시계획시설결정을 관보에 고시" -/
  f2 : w.known = some (.general 19930821)
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.special = none

theorem holding (w : World) (hf : Findings w) : PastPeriod w := by
  refine ⟨19931214, Or.inl hf.f1, Or.inl ⟨19930821, 60, Or.inl ?_, baseDays_60 w hf.f3 (by decide) (by decide), not_within_of w (by decide)⟩⟩
  simp [hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 19931214
    known := some (.general 19930821) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C96Nu13927
