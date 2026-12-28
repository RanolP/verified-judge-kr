import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 1993-05-11 선고 93다4816 (임금등)

원문: precedent-kr `민사/대법원/대법원_1993-05-11_93다4816.md` (sha256 `0c44ccc4809f9096…`).
문장 대장: `docs/overt56/ledger/93다4816.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C93Da4816

namespace I1

/-!
## 쟁점 93다4816-1 — hold-out(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당한다
[s16] 원문: "그 지급조건 및 내용 등에 비추어 근로의 대가로 정기적, 일률적으로 지급된 임금이라고 봄이 상당하므로 통상임금에 포함된다고 판단하고"

**미증명** (other): 순환: 식대보조비가 후생적 급부인지 근로의 대가인지가 다툼인데, 소정근로 대가성(forWork)을 말하는 구절은 그 다툼에 대한 결론 문장뿐이다. 고정성(fixedInAdvance)을 따로 말한 구절도 없다. 정기성과 일률성만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "피고 공사가 전 근로자에게 출근일에 한하여 일정 금액 상당의 식사를 현물로 제공하되" -/
  f1 : w.recipients = some .all
  /-- [s16] 원문: "출근일에 한하여 일정 금액 상당의 식사를 현물로 제공하되, 식사를 제공받지 아니하는 근로자에게는 위 금원에 상당하는 구판장이용 구매권(쿠폰)을 지급하여 온 사실" -/
  f2 : w.schedule = some .periodic

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Regular w ∧ Uniform w := by
  exact ⟨hf.f2, Or.inl hf.f1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipients := some .all
    schedule := some .periodic }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 93다4816-2 — hold-out(사후 검증)

법원의 결론: 연장근로 가산임금을 지급할 의무가 없다
[s9] 원문: "원고들의 시간외근로에 관한 주장을 배척하고 있다"

**미증명** (no_facts): 연장근로가 아니라고 하려면 1주의 근로시간도 있어야 하는데 판결문에 1주의 근로시간이나 근무일수가 없다. 갱내 근로여서 기준근로시간이 더 짧은 근로자(shorterLimit)인지도 문제인데, 판결문은 단체협약의 1일 6시간만 말하고 구 근로기준법 제43조는 참조조문에만 있다. 1일 8시간을 넘지 않는다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "위 취업회에 소요되는 약 10분을 근로시간에 포함하더라도 단체협약 소정의 1일 근로시간인 6시간에 미달한다" -/
  f1 : ∃ m, w.dayMin = some m ∧ m < 360

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ OverDay w := by
  rintro ⟨m, hm, hlt⟩
  obtain ⟨n, hn, hle⟩ := hf.f1
  rw [hm] at hn
  cases hn
  exact absurd (Nat.lt_trans hlt hle) (by decide)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dayMin := some 350 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.OvertimeLeave.Cases.C93Da4816
