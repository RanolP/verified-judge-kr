import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1995-03-24 선고 94누13077 (제2차납세의무자에대한부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-03-24_94누13077.md` (sha256 `9412532bfc6d7cc9…`).
문장 대장: `docs/nts39/ledger/94누13077.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C94Nu13077

namespace I1

/-!
## 쟁점 94누13077-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 진다
[s10] 원문: "원고들에게 제2차 납세의무가 있다고 본 조치는 정당하고"

**미증명** (no_facts): 판결문에는 원고들과 그 특수관계인의 주식 보유(주주명부 등 자료의 등재 내용, 지분율)와 특수관계의 내용을 말하는 구절이 없다. 법원은 형식상 주주라는 사정이 증명되지 않았다는 점만 판단했다. 그래서 Majority w를 끌어낼 수 없다. 법인 재산의 부족을 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 국세기본법(1993.12.31. 법률 제4672호로 개정되기 전의 것) 제39조 제2호" -/
  f1 : w.lawBefore = some 4672
  /-- [m1] 원문: "구 국세기본법시행령(1994.12.31. 대통령령 제14475호로 개정되기 전의 것) 제20조" -/
  f2 : w.decreeBefore = some 14475
  /-- [s10] 원문: "실질적 주주가 아니고 명의를 차용당한 형식상 주주에 불과하다는 등의 특별한 사정을 입증하지 못하는 한 소외 회사의 제2차 납세의무자로서의 책임을 면할 수 없는데" -/
  f3 : w.role = .shareholder

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "위와 같은 특별한 사정이 있다는 점에 부합하는 듯한 거시 증거는 믿을 수 없고, 달리 이를 인정할 증거가 없다면서" -/
  a1 : ∀ h, h ∈ w.holders → h.rel = .self → ¬ w.nominal h

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Pre1993 w ∧ EligibleRole w ∧ Thr51 w := by
  exact ⟨by simp [Pre1993, hf.f1], Or.inl hf.f3, by simp [Thr51, hf.f1]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4672
    decreeBefore := some 14475
    role := .shareholder }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C94Nu13077
