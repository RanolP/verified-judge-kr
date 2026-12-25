import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 2009-09-10 선고 2009두7462 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-09-10_2009두7462.md` (sha256 `0c08b85af78efd05…`).
문장 대장: `docs/pit101/ledger/2009두7462.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C2009Du7462

namespace I1

/-!
## 쟁점 2009두7462-1 — 보정용

법원의 결론: 부당행위계산 부인 처분이 적법하다
[s11] 원문: "조세부담을 부당하게 감소시킨 것으로 봄이 상당하고"

**미증명** (no_facts): 주식회사 □□이 원고의 특수관계자라는 사실·판단 구절이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "제41조" -/
  f1 : w.basis = .art41
  /-- [s11] 원문: "1999년도 귀속 임대료" -/
  f2 : w.actDate = some 19990101
  /-- [s11] 원문: "1999년도 귀속 임대료를 지급받지 아니한" -/
  f3 : w.income = .realEstateRent
  /-- [s11] 원문: "예식장 건물 부지로 사용할 것을 승낙한" -/
  f4 : w.deal = .provide
  /-- [s11] 원문: "일체의 사용대가를 지급받지 않은" -/
  f5 : w.price = 0

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : IncomeCovered w ∧ TypeMet w := by
  exact ⟨by simp [IncomeCovered, hf.f1, hf.f3, Before, hf.f2], by simp [TypeMet, hf.f1, hf.f4, hf.f5]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art41
    actDate := some 19990101
    income := .realEstateRent
    deal := .provide
    price := 0 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C2009Du7462
