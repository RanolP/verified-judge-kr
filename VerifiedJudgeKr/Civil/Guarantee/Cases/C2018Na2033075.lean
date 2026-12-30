import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 서울고등법원 2019-07-16 선고 2018나2033075 (손해배상(기))

원문: precedent-kr `민사/하급심/서울고등법원_2019-07-16_2018나2033075.md` (sha256 `6b48ffb8888ba4b4…`).
문장 대장: `docs/guar428/ledger/2018나2033075.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2018Na2033075

namespace I1

/-!
## 쟁점 2018나2033075-1 — hold-out(사후 검증)

법원의 결론: 보증인 보호를 위한 특별법이 적용된다
[s72] 원문: "피고 2는 보증인보호법의 보호를 받는 보증인에 해당한다"

**미증명** (other): 순환. 다툰 점이 배우자인 보증인이 주채무자와 경제적 이익을 공유하거나 경영에 영향을 미쳤는지이고, 법원의 답은 평가 술어 otherExcluded의 부정과 같다. 그 판단을 전제로 받지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s35] 원문: "2015. 3. 24.경 피고 2의 인감증명서를 첨부하여" -/
  f1 : 20150301 ≤ w.madeOn ∧ w.madeOn ≤ 20150331
  /-- [s35] 원문: "연대하여 지급책임을 질 것을 확인하고" -/
  f2 : w.personal = true
  /-- [s43] 원문: "원고의 피고 1에 대한 외상대금 채권액은 250,493,583원" -/
  f3 : w.moneyDebt = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : FromDate w specialFrom ∧ w.personal = true ∧ w.moneyDebt = true := by
  exact ⟨Or.inl (Nat.le_trans (by decide) hf.f1.1), hf.f2, hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    madeOn := 20150324 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2018나2033075-2 — hold-out(사후 검증)

법원의 결론: 방식을 갖추지 못해 보증의 효력이 없다
[s79] 원문: "‘기명날인’ 방식을 준수하였다고 보기는 어렵다고 할 것이고"

**미증명** (vocab_gap): 법원이 인정한 사실은 보증인의 성명 기재가 없고 남편이 인감도장만 날인했다는 것이다. 규칙의 sealMark는 기명과 날인을 나누지 않아 이 사실을 옮길 수 없다. sealMark = .absent로 옮기면 날인만으로는 기명날인이 아니라는, 다툰 점에 대한 법원의 판단을 사실로 넣는 것이 된다(순환).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s35] 원문: "2015. 3. 24.경 피고 2의 인감증명서를 첨부하여" -/
  f1 : 20150301 ≤ w.madeOn ∧ w.madeOn ≤ 20150331
  /-- [s35] 원문: "연대하여 지급책임을 질 것을 확인하고" -/
  f2 : w.personal = true
  /-- [s43] 원문: "원고의 피고 1에 대한 외상대금 채권액은 250,493,583원" -/
  f3 : w.moneyDebt = true
  /-- [s35] 원문: "이 사건 연대채무확약서’라 한다)를 원고에게 교부하였다" -/
  f4 : w.writing = true
  /-- [s78] 원문: "피고 2의 성명은 아무 곳에도 기재되어 있지 않고" -/
  f5 : w.signMark = .absent

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s72] 원문: "피고 2는 보증인보호법의 보호를 받는 보증인에 해당한다" -/
  a1 : ¬ Excluded w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : FormRegime w ∧ ¬ Signed w := by
  refine ⟨Or.inr ⟨Or.inl (Nat.le_trans (by decide) hf.f1.1), hf.f2, hf.f3, ha.a1⟩, ?_⟩
  intro h
  simp [Signed, hf.f5] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    madeOn := 20150324
    writing := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, Excluded]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2018나2033075-3 — hold-out(사후 검증)

법원의 결론: 근보증의 최고액을 서면으로 특정하지 않아 무효다
[s91] 원문: "보증인보호법 제6조에 정한 근보증채무 최고액의 특정이 없으므로, 그 효력이 없다고 보아야 한다"

**미증명** (other): 순환. 다툰 점이 최고액이 서면으로 특정되었는지이고, 서면 자체로 최고액을 알 수 있는 구체적인 기재가 전혀 없었다는 법원의 말은 평가 술어 capFixed의 부정과 같다. 그 판단을 전제로 받지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s35] 원문: "2015. 3. 24.경 피고 2의 인감증명서를 첨부하여" -/
  f1 : 20150301 ≤ w.madeOn ∧ w.madeOn ≤ 20150331
  /-- [s35] 원문: "연대하여 지급책임을 질 것을 확인하고" -/
  f2 : w.personal = true
  /-- [s43] 원문: "원고의 피고 1에 대한 외상대금 채권액은 250,493,583원" -/
  f3 : w.moneyDebt = true
  /-- [s87] 원문: "그 보증채무의 최고액이 명시적으로 기재되어 있지 않을 뿐만 아니라" -/
  f4 : w.capStated = false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s72] 원문: "피고 2는 보증인보호법의 보호를 받는 보증인에 해당한다" -/
  a1 : ¬ Excluded w
  /-- [s86] 원문: "계속적으로 발생하는 채무에 대한 것으로서 근보증계약에 해당하고" -/
  a2 : w.openEnded

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : SpecialRegime w ∧ w.openEnded ∧ w.capStated = false := by
  exact ⟨⟨Or.inl (Nat.le_trans (by decide) hf.f1.1), hf.f2, hf.f3, ha.a1⟩, ha.a2, hf.f4⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    madeOn := 20150324
    openEnded := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base, Excluded]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.Guarantee.Cases.C2018Na2033075
