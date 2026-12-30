import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 서울행정법원 None 선고 2018구합89824 (직장어린이집 지원금 지원결정 취소 및 지원금 반환 조치 처분 취소)

원문: precedent-kr `일반행정/하급심/서울행정법원_0000-00-00_2018구합89824.md` (sha256 `5d388a2ab246537b…`).
문장 대장: `docs/empins70/ledger/2018구합89824.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2018GuHap89824

namespace I1

/-!
## 쟁점 2018구합89824-1 — 검증용(사후 검증)

법원의 결론: 처분(부지급·불인정·제한·반환·추가징수, 반환청구)이 적법하다(이유 있다)
[s98] 원문: "이 사건 처분은 적법하다."

**미증명** (vocab_gap): 순환: 부정한 방법인지는 모니터링요원이 실제로 고용된 근로자(피보험자)인지에 달려 있고 원고가 바로 그 점을 다툰다. 지원요건을 못 갖췄다는 것(reqFact·eligible)과 거짓으로 신고했다는 것(act)은 모두 "실질적인 근로를 제공하지 않으면서 근로관계를 위장해 취득신고한 것에 불과하다"는 법원의 결론에서만 나온다. 다툼 없는 사실로 적힌 것은 24명이 모니터링요원으로 취득신고되었다는 것과, 그들에게 피보험자격이 없다면 비율이 1/4 이하라는 조건부 사실뿐이다(s45). 자녀 비율(4분의 1) 미달에 해당하는 ReqFact도 없어 .other와 ¬eligible로 받을 수밖에 없는데 그것이 다툰 점의 답이다.  신뢰보호·이유제시 하자·재량권 남용을 배척한 판단도 다툰 점의 결론이라 전제로 받지 않았고, excusable은 판결이 말하지 않아 Overridden의 부정도 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "직장어린이집 지원대상으로서 피고로부터 시설매입비, 시설전환비, 교재교구비 등의 설치비" -/
  f1 : w.program = .subsidy
  /-- [s11] 원문: "합계액 386,073,000원을 반환하고" -/
  f2 : w.measure = .refundFraud
  /-- [s6] 원문: "인건비 및 운영비(을 제15호증 참조)를 지원받아왔다" -/
  f3 : w.recipient = some .self

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Addressee w ∧ Mandatory w := by
  refine ⟨?_, ?_⟩
  · simp [Addressee, hf.f3]
  · simp only [Mandatory, hf.f2]
    exact Or.inl hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipient := some .self }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2018구합89824-2 — 검증용(사후 검증)

법원의 결론: 처분(부지급·불인정·제한·반환·추가징수, 반환청구)이 적법하다(이유 있다)
[s98] 원문: "이 사건 처분은 적법하다."

**미증명** (vocab_gap): 순환: 부정한 방법인지는 모니터링요원이 실제로 고용된 근로자(피보험자)인지에 달려 있고 원고가 바로 그 점을 다툰다. 지원요건을 못 갖췄다는 것(reqFact·eligible)과 거짓으로 신고했다는 것(act)은 모두 "실질적인 근로를 제공하지 않으면서 근로관계를 위장해 취득신고한 것에 불과하다"는 법원의 결론에서만 나온다. 다툼 없는 사실로 적힌 것은 24명이 모니터링요원으로 취득신고되었다는 것과, 그들에게 피보험자격이 없다면 비율이 1/4 이하라는 조건부 사실뿐이다(s45). 자녀 비율(4분의 1) 미달에 해당하는 ReqFact도 없어 .other와 ¬eligible로 받을 수밖에 없는데 그것이 다툰 점의 답이다.  신뢰보호·이유제시 하자·재량권 남용을 배척한 판단도 다툰 점의 결론이라 전제로 받지 않았고, excusable은 판결이 말하지 않아 Overridden의 부정도 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "직장어린이집 지원대상으로서 피고로부터 시설매입비, 시설전환비, 교재교구비 등의 설치비" -/
  f1 : w.program = .subsidy
  /-- [s11] 원문: "합계액의 2배인 637,946,000원을 추가징수금으로서 납부하라" -/
  f2 : w.measure = .levy
  /-- [s6] 원문: "인건비 및 운영비(을 제15호증 참조)를 지원받아왔다" -/
  f3 : w.recipient = some .self
  /-- [s11] 원문: "합계액의 2배인 637,946,000원을 추가징수금으로서 납부하라" -/
  f4 : w.levyPct = some 200
  /-- [s6] 원문: "원고는 2011. 10.경부터 직장어린이집 지원대상으로서 피고로부터" -/
  f5 : ∃ a, w.receivedFrom = some a ∧ 20110101 ≤ a

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Addressee w ∧ LevyWithin w := by
  refine ⟨?_, ?_⟩
  · simp [Addressee, hf.f3]
  · obtain ⟨a, h1, h2⟩ := hf.f5
    refine ⟨200, hf.f4, Or.inl ⟨500, ?_, by decide⟩⟩
    unfold LevyCap
    rw [hf.f1]
    exact Or.inl ⟨a, h1, Nat.le_trans (by decide) h2, rfl⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    measure := .levy
    recipient := some .self
    levyPct := some 200
    receivedFrom := some 20160101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.EmploymentInsurance.Cases.C2018GuHap89824
