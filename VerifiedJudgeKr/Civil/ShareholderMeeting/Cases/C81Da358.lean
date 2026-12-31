import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1982-04-27 선고 81다358 (주주총회결의무효확인)

원문: precedent-kr `민사/대법원/대법원_1982-04-27_81다358.md` (sha256 `3daad92721d9223c…`).
문장 대장: `docs/shmeet376/ledger/81다358.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C81Da358

namespace I1

/-!
## 쟁점 81다358-1 — hold-out(사후 검증)

법원의 결론: 결의를 다투는 소가 적법하다(기간·적격·이익)
[s14] 원문: "원고들이 피고 회사의 실질적 주주가 아니라는 이유만으로 이 사건 소를 제기할 이익이 없다고 한 원심조치는"

이 판결이 스스로 세운 법리로 증명함: removed_may_sue
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 무효확인을 구하는 주주총회의 결의" -/
  f1 : w.suitKind = some .declare
  /-- [s14] 원문: "이 사건 무효확인을 구하는 주주총회의 결의에 의하여 그 직을 박탈당한 이사로서 이 사건 청구를 하고 있음이 명백" -/
  f2 : w.removedByThis = some true

theorem holding (w : World) (hf : Findings w) : RemovedMaySue w := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suitKind := some .declare
    removedByThis := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 81다358-2 — hold-out(사후 검증)

법원의 결론: 결의를 다투는 소가 적법하다(기간·적격·이익)
[s15] 원문: "과거의 사실확인을 구하는 것으로서 소의 이익이 없다고 한 원심판시는"

이 판결이 스스로 세운 법리로 증명함: liquidator_office
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고들의 이 사건 주주총회결의 무효확인 청구도" -/
  f1 : w.suitKind = some .declare
  /-- [s15] 원문: "해산되기 이전에 이미 임기가 만료되어 버린 임원의 선임결의" -/
  f2 : w.matter = some .directorElection
  /-- [s12] 원문: "피고 회사는 1966.3.25 존립기간 만료로 인하여 당연히 해산되었다는 사실" -/
  f3 : w.dissolvedBy = some .term
  /-- [s15] 원문: "피고 회사의 청산인 선임결의의 무효를 다투는 청구가 포함되어 있어" -/
  f4 : w.liquidatorClaim = some true
  /-- [s15] 원문: "원고들의 이 사건 주주총회결의 무효확인 청구도 피고 회사의 주주 또는 이사로서" -/
  f5 : w.claimsAs = some [.shareholder, .director]

theorem holding (w : World) (hf : Findings w) : LiquidatorInterest w := by
  exact ⟨hf.f1, Or.inl hf.f2, hf.f3, hf.f4, _, hf.f5, Or.inl (by simp)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suitKind := some .declare
    matter := some .directorElection
    dissolvedBy := some .term
    liquidatorClaim := some true
    claimsAs := some [.shareholder, .director] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C81Da358
