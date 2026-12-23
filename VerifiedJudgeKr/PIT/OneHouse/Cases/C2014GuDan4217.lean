import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 서울행정법원 2014-05-15 선고 2014구단4217 (양도소득세부과처분취소)

원문: precedent-kr `세무/하급심/서울행정법원_2014-05-15_2014구단4217.md` (sha256 `df7d98b546c6c1ae…`).
문장 대장: `docs/pit_onehouse/ledger/2014구단4217.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2014GuDan4217

namespace I1

/-!
## 쟁점 2014구단4217-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 1세대1주택이나 고가주택이어서 기준금액 초과분만 과세한다
[s16] 원문: "위 건물 전체를 주택으로 보아 양도차익을 산정하여야 할 것임에도, 주택 면적이 주택 외 면적보다 적다는 것을 전제로 한 이 사건 처분은 위법하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s9] 원문: "2011. 2. 21. 소외인 등에게 이를 1,600,000,000원에 양도하였고" -/
  f3 : w.transfer = some 20110221
  /-- [s9] 원문: "2011. 2. 21. 소외인 등에게 이를 1,600,000,000원에 양도하였고" -/
  f4 : w.price = some 1600000000
  /-- [s16] 원문: "이 사건 건물 주택 부분의 실제 면적이 등기부등본 등 공부상 기재와 달리 주택 외 부분보다 크다는 사실은 피고도 자인하고 있으므로" -/
  f5 : ∃ d o, w.dwellingArea = some d ∧ w.otherArea = some o ∧ o < d

theorem holding (w : World) (hf : Findings w) : WholeHouse w ∧ HighPrice w := by
  refine ⟨hf.f5, 1600000000, hf.f4, Or.inr (Or.inl ⟨?_, ?_, by decide⟩)⟩
  · simp [On, hf.f2, hf.f3]
  · simp [LawOff, hf.f1, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transfer := some 20110221
    price := some 1600000000
    dwellingArea := some 2
    otherArea := some 1 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2014GuDan4217
