import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 대법원 2012-09-13 선고 2010두9600 (신규고용촉진장려금반환명령취소청구)

원문: precedent-kr `일반행정/대법원/대법원_2012-09-13_2010두9600.md` (sha256 `32d03c21479300a9…`).
문장 대장: `docs/empins70/ledger/2010두9600.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2010Du9600

namespace I1

/-!
## 쟁점 2010두9600-1 — 보정용

법원의 결론: 처분(부지급·불인정·제한·반환·추가징수, 반환청구)이 적법하다(이유 있다)
[s23] 원문: "소외인에 관하여 지급된 장려금 전부에 대하여 지급처분을 취소하고 반환하도록 한 부분은 적법하지만"

**미증명** (vocab_gap): 순환: 상고이유 제1점은 감원방지기간 중에 고용조정으로 이직시켰는지(근로계약의 존속과 소멸)다(s11). laidOffOn은 고용조정으로 이직시킨 날이어서 다툰 답이 들어 있고, 근로계약이 끝났다거나 고용조정에 해당한다는 말은 원심의 판단(s10)이다. 2007. 3. 31. 고용조정으로 이직시켰다면 감원방지기간 안이고 처분사유가 선다는 조건부 명제만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "피고로부터 같은 해 11.부터 2007. 7.까지 장려금으로 합계 48,199,310원을 지급받았는데" -/
  f1 : w.program = .subsidy
  /-- [s14] 원문: "소외인이 감원방지기간 중에 고용조정으로 이직되었다는 이유로 위 근로자들 31명에게 지급된 장려금 전액에 대하여 지급처분을 취소하고" -/
  f2 : w.measure = .revokeLayoff
  /-- [s10] 원문: "소외인은 2006. 10. 13.부터 이 사건 작업현장에서 청소작업을 시작하였으므로" -/
  f3 : w.hiredOn = some 20061013
  /-- [s23] 원문: "소외인에 관하여 지급된 장려금 전부에 대하여 지급처분을 취소하고 반환하도록 한 부분" -/
  f5 : w.ownShareOnly = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.laidOffOn = some 20070331 → Ground w := by
  intro h
  simp only [Ground, hf.f2]
  exact ⟨⟨20061013, 20070331, hf.f3, h, by decide, by decide⟩, Or.inl hf.f5⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    measure := .revokeLayoff
    hiredOn := some 20061013
    laidOffOn := some 20070331
    ownShareOnly := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010두9600-2 — 보정용

법원의 결론: 처분이 위법하다(반환청구가 이유 없다)
[s23] 원문: "나머지 장려금 지급대상 근로자들 30명에 관한 장려금 부분에 대하여까지 지급처분을 취소하고 반환하도록 한 부분은 공익상의 필요와 그로 인하여 원고가 입을 불이익과의 사이에 형평을 잃어 재량권을 일탈·남용한 것이라고 봄이 상당하다"

**미증명** (no_facts): 순환: NoGround에는 다른 근로자 몫까지 취소할 특별한 사정이 없다는 것(¬ specialReason)이, Overridden에는 재량권 남용(abuse)이 필요하다. 둘 다 이 쟁점에서 다툰 점의 답인데, 판결에는 재량권을 일탈·남용했다는 결론만 있고 특별한 사정이 없다고 따로 말한 구절이 없다. 특별한 사정이 없으면 처분사유가 없다는 조건부 명제만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "피고로부터 같은 해 11.부터 2007. 7.까지 장려금으로 합계 48,199,310원을 지급받았는데" -/
  f1 : w.program = .subsidy
  /-- [s14] 원문: "소외인이 감원방지기간 중에 고용조정으로 이직되었다는 이유로 위 근로자들 31명에게 지급된 장려금 전액에 대하여 지급처분을 취소하고" -/
  f2 : w.measure = .revokeLayoff
  /-- [s23] 원문: "이를 넘어서서 소외인의 이직을 이유로 나머지 장려금 지급대상 근로자들 30명에 관한 장려금 부분에 대하여까지 지급처분을 취소하고 반환하도록 한 부분" -/
  f3 : w.ownShareOnly = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ w.specialReason → NoGround w := by
  intro h
  simp only [NoGround, hf.f2]
  exact ⟨hf.f3, h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    measure := .revokeLayoff
    ownShareOnly := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.EmploymentInsurance.Cases.C2010Du9600
