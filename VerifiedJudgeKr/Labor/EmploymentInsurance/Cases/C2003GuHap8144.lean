import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 대구지방법원 2004-11-11 선고 2003구합8144 (고용유지지원금지급거부등처분취소)

원문: precedent-kr `일반행정/하급심/대구지방법원_2004-11-11_2003구합8144.md` (sha256 `856640462d3b3458…`).
문장 대장: `docs/empins70/ledger/2003구합8144.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2003GuHap8144

namespace I1

/-!
## 쟁점 2003구합8144-1 — 검증용(사후 검증)

법원의 결론: 처분이 위법하다(반환청구가 이유 없다)
[s37] 원문: "위 금액을 초과하여 반환을 명한 고용유지지원금 반환처분은 위법하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "고용유지지원금으로 지급받았다" -/
  f1 : w.program = .subsidy
  /-- [s15] 원문: "2001년도 7, 8, 9월분으로 지급된 고용유지지원금 37,199,030원의 반환처분" -/
  f2 : w.measure = .refundFraud
  /-- [s25] 원문: "소외 1, 소외 2를 원고의 근로자로 하여 고용보험피보험자 취득신고를 하고" -/
  f3 : w.reqFact = some .other
  /-- [s15] 원문: "2001년도 7, 8, 9월분으로 지급된 고용유지지원금 37,199,030원의 반환처분" -/
  f4 : w.ordered = some 37199030
  /-- [s29] 원문: "합계 37,199,030원(그 중 소외 1에 대한 지원금은 3,139,633원, 소외 2에 대한 지원금은 2,543,112원)을 고용유지지원금으로 지급받았다" -/
  f5 : w.grossPaid = some 37199030
  /-- [s29] 원문: "합계 37,199,030원(그 중 소외 1에 대한 지원금은 3,139,633원, 소외 2에 대한 지원금은 2,543,112원)을 고용유지지원금으로 지급받았다" -/
  f6 : ∃ l, w.legitPaid = some l ∧ 31516285 ≤ l

theorem holding (w : World) (hf : Findings w) : NoGround w := by
  obtain ⟨l, h6, hl⟩ := hf.f6
  simp only [NoGround, hf.f2]
  refine Or.inr ⟨37199030, 37199030 - l, hf.f4, ?_, ?_⟩
  · simp only [RefundCap, hf.f1, hf.f3]
    exact ⟨_, _, hf.f5, h6, rfl⟩
  · have h : (0 : Int) < l := Int.lt_of_lt_of_le (by decide) hl
    exact Int.sub_lt_self _ h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reqFact := some .other
    ordered := some 37199030
    grossPaid := some 37199030
    legitPaid := some 31516285 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2003구합8144-2 — 검증용(사후 검증)

법원의 결론: 처분(부지급·불인정·제한·반환·추가징수, 반환청구)이 적법하다(이유 있다)
[s38] 원문: "이에 상응하는 5,682,770원의 추가징수처분은 모두 적법하다"

**미증명** (vocab_gap): 순환: 다툰 점은 소외 1·2가 원고의 근로자여서 지원금을 받을 요건을 갖췄는지다. 규칙에는 근로자성을 정하는 사실 어휘가 없어, 자격 없음(¬ w.eligible)과 거짓 기재(act)를 모두 s33의 '원고의 근로자라고 할 수 없다'는 결론에서 받아야 한다. 인정사실(지휘·감독, 출퇴근 관리, 급여 지급 방식 등)은 옮길 자리가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "고용유지지원금으로 지급받았다" -/
  f1 : w.program = .subsidy
  /-- [s15] 원문: "5,682,770원의 추가징수처분" -/
  f2 : w.measure = .levy
  /-- [s25] 원문: "소외 1, 소외 2를 원고의 근로자로 하여 고용보험피보험자 취득신고를 하고" -/
  f3 : w.reqFact = some .other
  /-- [s12] 원문: "고용유지지원금 신청을 하여" -/
  f4 : w.recipient = some .self
  /-- [s38] 원문: "소외 1, 소외 2에 대하여 지급된 5,682,770원의 반환처분, 이에 상응하는 5,682,770원의 추가징수처분" -/
  f5 : w.levyPct = some 100
  /-- [s15] 원문: "대구지방노동청장은 2002. 9. 12." -/
  f6 : w.disposedOn = some 20020912
  /-- [s15] 원문: "2002. 9. 12. 원고가 근로자로 신고하여 고용유지지원금을 받은" -/
  f7 : ∃ b, w.receivedTo = some b ∧ b ≤ 20020912

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Addressee w ∧ LevyWithin w := by
  refine ⟨by simp [Addressee, hf.f4], 100, hf.f5, Or.inl ⟨100, ?_, by decide⟩⟩
  obtain ⟨b, hb, hle⟩ := hf.f7
  simp only [LevyCap, hf.f1]
  exact Or.inr ⟨b, hb, Nat.lt_of_le_of_lt hle (by decide), trivial⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    measure := .levy
    reqFact := some .other
    recipient := some .self
    levyPct := some 100
    disposedOn := some 20020912
    receivedTo := some 20020912 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.EmploymentInsurance.Cases.C2003GuHap8144
