import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1992-12-11 선고 92누10906 (제2차납세의무자지정처분등취소)

원문: precedent-kr `세무/대법원/대법원_1992-12-11_92누10906.md` (sha256 `40c5d364940c985b…`).
문장 대장: `docs/nts39/ledger/92누10906.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C92Nu10906

namespace I1

/-!
## 쟁점 92누10906-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 진다
[s9] 원문: "원고들이 위 법 소정의 제2차납세의무자인 과점주주에 해당한다고 판시하는 한편"

**미증명** (no_facts): 원고 1, 원고 2와 그 특수관계인의 지분율, 특수관계의 내용을 말하는 구절이 없어 Majority w를 끌어낼 수 없다. 제2차 납세의무 납부고지일이나 '개정되기 전의 것' 표기도 없어 Pre1993 w도 끌어낼 수 없다. '과점주주에 해당한다'는 판단 자체를 전제로 받는 것은 순환이라 하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s9] 원문: "원고 1, 원고 2가 이 사건 각 국세납부의무성립일 현재 주주명부상 소외 회사의 주주로 등재되어 있을 뿐 아니라" -/
  f2 : w.role = .shareholder
  /-- [s9] 원문: "원고 1, 원고 2가 이 사건 각 국세납부의무성립일 현재 주주명부상 소외 회사의 주주로 등재되어 있을 뿐 아니라" -/
  f3 : ∃ h, h ∈ w.holders ∧ h.rel = .self ∧ h.status = .registered

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "위 원고들이 형식적으로 주주명부나 법인등기부상에 주주 또는 이사나 감사로 등재되었을 뿐 회사의 운영에 관여한 사실이 없다는 소외 회사의 대표이사이자 위 원고들의 친척인 증인 소외 1 및 그의 친구인 증인 소외 2의 증언은 그들과 위 원고들과의 관계 등에 비추어 믿을 수 없다는 이유로 이를 배척하여" -/
  a1 : ∀ h, h ∈ w.holders → h.rel = .self → ¬ w.nominal h

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : EligibleRole w ∧ ∃ h, h ∈ w.holders ∧ h.rel = .self ∧ h.status = .registered ∧ ¬ w.nominal h := by
  obtain ⟨h, hm, hs, hr⟩ := hf.f3
  exact ⟨Or.inl hf.f2, h, hm, hs, hr, ha.a1 h hm hs⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    holders := [{ rel := .self, bp := 0, status := .registered }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 92누10906-2 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s9] 원문: "위 법조 소정의 과점주주에 해당한다고 볼 수 없다고 판시하였는바, 이러한 원심의 사실인정과 판단은 기록과 앞서 본 판례의 취지에 비추어 수긍이 가고"

**미증명** (rule_gap): 법원이 책임을 부정한 이유는 '회사의 운영에 참가하는 등 회사를 실질적으로 지배할 위치에 있었다고 볼 증거가 없다'는 것이다. 규칙의 1993년 전 제39조 제2호에는 '실질적으로 지배할 수 있는 위치' 요건이 없고(과반수 주식 소유집단의 일원인지와 형식상 주주인지만 본다), 판결문은 원고 3이 명의를 도용당했거나 차명으로 등재된 형식상 주주라고 말하지 않아 w.nominal을 판단 전제로 받을 수 없다. 지분율도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s9] 원문: "원고 3은 주주명부상 주주로 등재되어 있는 사실이 인정될 뿐" -/
  f2 : w.role = .shareholder
  /-- [s9] 원문: "원고 3은 주주명부상 주주로 등재되어 있는 사실이 인정될 뿐" -/
  f3 : ∀ h, h ∈ w.holders → h.rel = .self → h.status = .registered

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : (∀ h, h ∈ w.holders → h.rel = .self → w.nominal h) → ¬ Liable39 w := by
  intro hn
  apply not_liable39_of_not_obligor
  exact not_obligor_of_not_majority w (by simp [hf.f2]) (not_majority_of_no_self w (fun x hx hs => ⟨hf.f3 x hx hs, hn x hx hs⟩))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    holders := [{ rel := .self, bp := 0, status := .registered }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.SecondaryLiability.Cases.C92Nu10906
