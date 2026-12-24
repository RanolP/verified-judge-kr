import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 2009-09-24 선고 2007두7505 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-09-24_2007두7505.md` (sha256 `189cba84869f57c1…`).
문장 대장: `docs/pit101/ledger/2007두7505.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C2007Du7505

namespace I1

/-!
## 쟁점 2007두7505-1 — 보정용

법원의 결론: 부당행위계산 부인 처분이 적법하다
[s11] 원문: "위와 같은 원심의 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (no_facts): 비교할 시가(금액)가 판결문에 없다. "저가로 제공함으로써 부담을 부당하게 감소"는 결론이라 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "제41조" -/
  f1 : w.basis = .art41
  /-- [s11] 원문: "이 사건 토지에 관한 지상권을 설정하여 주고" -/
  f2 : w.deal = .provide
  /-- [s11] 원문: "그 대가로 지급받은 연 5,000만 원" -/
  f3 : w.price = 50000000
  /-- [s17] 원문: "지료 명목으로 매년 일정한 금원을 지급받아 왔을 뿐만 아니라" -/
  f4 : w.income = .superficiesRent

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "특수관계자인 소외 주식회사" -/
  a1 : w.relatedFound

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : IncomeCovered w ∧ Related w := by
  exact ⟨by simp [IncomeCovered, hf.f1, hf.f4], Or.inr (Or.inr (Or.inr ha.a1))⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art41
    deal := .provide
    price := 50000000
    income := .superficiesRent
    relatedFound := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C2007Du7505
