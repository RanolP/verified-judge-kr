import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1995-12-22 선고 95누13203 (제2차납세의무자지정처분등취소)

원문: precedent-kr `세무/대법원/대법원_1995-12-22_95누13203.md` (sha256 `3a8c92b72714278e…`).
문장 대장: `docs/nts39/ledger/95누13203.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C95Nu13203

namespace I1

/-!
## 쟁점 95누13203-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 진다
[s9] 원문: "원고들에게 제2차 납세의무가 있다고 판단하였음은 옳고"

**미증명** (no_facts): 판결문에 원고들의 주식 보유를 말하는 인정사실 구절이 없다. 소외 회사가 주식회사이고 원고들이 주주명부 등에 주주로 올라 있다는 구절, 원고들과 특수관계인의 지분율, 과반수 주식 소유집단의 일원(과점주주)이라는 판단 구절이 모두 없어 Oligo w(EligibleRole, Majority)가 증명되지 않는다. 법원은 명의 도용·차명이라는 특별한 사정의 증명이 없다는 점만 판단했다. 조문 버전(Pre1993)은 표기로 정해져 과점주주이면 출자자 요건을 채운다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 국세기본법(1993. 12. 31. 법률 제4672호로 개정되기 전의 것) 제39조 제2호" -/
  f1 : w.lawBefore = some 4672

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고들이 내세우는 거시증거들만으로는 원심판시의 여러 사정들에 비추어 위와 같은 특별한 사정이 있다는 점을 인정하기에 부족하다" -/
  a1 : ∀ h, h ∈ w.holders → h.rel = .self → ¬ w.nominal h

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Oligo w → ¬ w.extraordinary → Obligor39 w := by
  intro h hx
  exact .pre1993 (by simp [Pre1993, hf.f1]) h hx

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4672 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C95Nu13203
