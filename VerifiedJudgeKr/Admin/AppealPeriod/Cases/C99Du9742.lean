import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1999-12-28 선고 99두9742 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1999-12-28_99두9742.md` (sha256 `1002056d090c154e…`).
문장 대장: `docs/admappeal27/ledger/99두9742.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C99Du9742

namespace I1

/-!
## 쟁점 99두9742-1 — 검증용(사후 검증)

법원의 결론: 심판청구가 청구기간을 지나 부적법하다
[s10] 원문: "원고는 같은 달 27. 처분이 있음을 알았다고 판단한 것은 정당하고"

**미증명** (other): 순환: 다툰 점이 안 날이 수령일(1997. 12. 27.)인가 담당부서에 전달된 날(12. 29.)인가인데, 추정을 깨는 사정이 없다(¬ w.rebutted)를 전제로 받으면 원고의 주장을 배척한 결론을 그대로 받는 것이 된다. 심판청구일도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "문서실에 근무하는 아르바이트 직원이 소외인으로부터 이 사건 납부고지서를 다른 우편물과 함께 수령한 후 퇴근하였고" -/
  f1 : w.known = some (.received 19971227 .staff)

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.rebutted ∨ Started w 19971227 := by
  by_cases h : w.rebutted
  · exact Or.inl h
  · exact Or.inr (Or.inl (by simp [ReceiptKnown, hf.f1, h]))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    known := some (.received 19971227 .staff) }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C99Du9742
