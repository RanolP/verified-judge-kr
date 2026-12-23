import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1995-10-12 선고 94누14001 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-10-12_94누14001.md` (sha256 `081cfa11b6e62321…`).
문장 대장: `docs/nts39/ledger/94누14001.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C94Nu14001

namespace I1

/-!
## 쟁점 94누14001-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 진다
[s9] 원문: "원고로서는 위 소외 회사들의 제2차 납세의무자로서의 책임을 면할 수 없다 할 것인바"

**미증명** (no_facts): 판결문은 주식이동상황명세서에 원고가 '과점주주로 기재되어 있다'고만 하고 원고와 특수관계인의 지분율, 특수관계의 내용을 적지 않았다. 그래서 Majority w를 사실에서 끌어낼 수 없다. '원고가 과점주주라는 점에 대한 입증이 있다'는 판단을 Majority w로 받는 것은 1993년 전 제2호에서 결론(과점주주 해당)을 그대로 되풀이하는 것이라 하지 않았다. 법인 재산의 부족을 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 국세기본법 (1993.12.31. 법률 제4672호로 개정되기 전의 것) 제39조 제2호" -/
  f1 : w.lawBefore = some 4672
  /-- [s9] 원문: "위 소외회사들이 과세관청에 제출한 주식이동상황명세서에 원고가 과점주주로 기재되어 있는 이상" -/
  f2 : w.role = .shareholder

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고가 주주명의를 도용 당하였거나 명의를 차용당한 형식상 주주에 불과하다는 등의 특별한 사정을 인정할만한 아무런 증거가 없으므로" -/
  a1 : ∀ h, h ∈ w.holders → h.rel = .self → ¬ w.nominal h

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Pre1993 w ∧ EligibleRole w ∧ Thr51 w := by
  exact ⟨by simp [Pre1993, hf.f1], Or.inl hf.f2, by simp [Thr51, hf.f1]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4672
    role := .shareholder }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C94Nu14001
