import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1997-09-12 선고 96누14661 (공장설립변경신고수리취소처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1997-09-12_96누14661.md` (sha256 `421eae61d5a511bf…`).
문장 대장: `docs/admappeal27/ledger/96누14661.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C96Nu14661

namespace I1

/-!
## 쟁점 96누14661-1 — 검증용(사후 검증)

법원의 결론: 심판청구가 청구기간을 지나 부적법하다
[s10] 원문: "행정심판법 제18조 제1항 소정의 행정심판 청구기간을 도과한 것으로서 부적법하다고 할 것이고"

이 판결이 스스로 세운 법리로 증명함: third_party_start
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "1995. 6. 13.에 이르러 비로소 원처분의 취소를 구하는 행정심판을 제기하였으므로" -/
  f1 : w.filed = some 19950613
  /-- [s10] 원문: "원처분에 대한 심판청구인 소외인 스스로가 1995. 1. 23. 원처분이 있음을 알았다고 자인하고 있으며(갑 제7호증)" -/
  f2 : w.known = some (.actual 19950123)
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.special = none

theorem holding (w : World) (hf : Findings w) : PastPeriod w := by
  refine ⟨19950613, Or.inl hf.f1, Or.inl ⟨19950123, 60, Or.inl ?_, baseDays_60 w hf.f3 (by decide) (by decide), not_within_of w (by decide)⟩⟩
  simp [hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 19950613
    known := some (.actual 19950123)
    special := none }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C96Nu14661
