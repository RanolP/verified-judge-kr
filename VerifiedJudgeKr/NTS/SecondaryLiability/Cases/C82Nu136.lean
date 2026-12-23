import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1983-02-22 선고 82누136 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-02-22_82누136.md` (sha256 `b21f83b99559bd5a…`).
문장 대장: `docs/nts39/ledger/82누136.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C82Nu136

namespace I1

/-!
## 쟁점 82누136-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 진다
[s13] 원문: "원고는 위 은행을 통하여 간접적으로 소외 회사의 운영을 실질적으로 지배할 수 있는 위치에 있었다고 봄이 상당할 것임에도 원심이 반대의 견해에서 판시와 같이 과점주주로서의 제2차 납세의무자가 될 수 없다고 판단한 조치는"

**미증명** (no_facts): 조문 버전을 정할 구절이 없다. 판결문에 "개정되기 전의 것" 표기가 없고 제2차 납세의무 납부고지일(Pre1993)도, 주된 납세의무 성립일의 날짜(Thr51)도 적혀 있지 않다(성립 "당시"라고만 한다). 선고일은 쓰지 않으므로 Pre1993 w와 ThresholdMet이 증명되지 않는다. 주주 지위, 2/3 등재, 형식상 주주가 아니라는 판단만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s11] 원문: "원고는 동회사의 주주명부상 발행주식 2/3의 소유자로 등재되어 있었으나" -/
  f2 : w.role = .shareholder
  /-- [s11] 원문: "납세의무가 성립될 당시 원고는 동회사의 주주명부상 발행주식 2/3의 소유자로 등재되어 있었으나" -/
  f3 : ∃ h, h ∈ w.holders ∧ h.rel = .self ∧ h.status = .registered ∧ 6666 ≤ h.bp

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "원고는 소외 회사의 형식상의 주주가 아닌 실질적인 진정한 주주라 할 것이고" -/
  a1 : ∀ h, h ∈ w.holders → h.rel = .self → ¬ w.nominal h

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : EligibleRole w ∧ ∃ h, h ∈ w.holders ∧ h.rel = .self ∧ Counts w h ∧ 5100 ≤ h.bp := by
  refine ⟨Or.inl hf.f2, ?_⟩
  obtain ⟨h, hm, hs, hr, hb⟩ := hf.f3
  refine ⟨h, hm, hs, ⟨Or.inr ⟨hr, ha.a1 h hm hs⟩, Or.inl (by rw [hs]; trivial)⟩, by omega⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    holders := [{ rel := .self, bp := 6666, status := .registered }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C82Nu136
