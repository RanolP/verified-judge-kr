import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2000-04-21 선고 99다70716 (청구이의)

원문: precedent-kr `민사/대법원/대법원_2000-04-21_99다70716.md` (sha256 `b9794a41e216f542…`).
문장 대장: `docs/seiz246/ledger/99다70716.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C99Da70716

namespace I1

/-!
## 쟁점 99다70716-1 — 검증용(사후 검증)

법원의 결론: 변제의 효과는 제3채무자에게 송달된 때 생긴다
[s9] 원문: "그 명령이 김해시에게 송달된 날인 1998. 5. 27.에 소급하여 전액 변제된 것으로 간주되어 소멸하였다고 한 원심의 판단은 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "그 명령이 1998. 5. 27. 제3채무자인 김해시에게 송달되어" -/
  f1 : w.servedOn = some 19980527
  /-- [s9] 원문: "같은 해 6월 11일 확정된 사실" -/
  f2 : w.final = some true
  /-- [s10] 원문: "원고의 김해시에 대한 급료채권은 이 사건 전부명령의 송달 시점에서 보아 그 존부 및 범위를 불확실하게 하는 요소를 내포하고 있는 장래의 채권이기는 하나" -/
  f3 : w.claim = some .conditional
  /-- [s9] 원문: "김해시로부터 매월 수령할 장래의 급료채권에 대하여" -/
  f4 : w.kind = some .wage
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.rectified = none
  /-- [s9] 원문: "채권압류 및 전부명령을 받아" -/
  f6 : w.order = some .transfer

theorem holding (w : World) (hf : Findings w) : DischargedOn w 19980527 := by
  have hs : serviceDate w = some 19980527 := by simp [serviceDate, hf.f5, hf.f1]
  exact ⟨⟨hf.f6, Or.inl ⟨_, hs⟩, Or.inl hf.f2, Or.inr (Or.inl hf.f3)⟩, hs⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    servedOn := some 19980527
    final := some true
    claim := some .conditional
    kind := some .wage }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C99Da70716
