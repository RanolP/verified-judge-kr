import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1991-11-22 선고 91다22131 (임시주주총회결의무효확인)

원문: precedent-kr `민사/대법원/대법원_1991-11-22_91다22131.md` (sha256 `9279d91a46305a34…`).
문장 대장: `docs/shmeet376/ledger/91다22131.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C91Da22131

namespace I1

/-!
## 쟁점 91다22131-1 — hold-out(사후 검증)

법원의 결론: 결의를 다투는 소가 부적법하거나 기간이 지났다
[s11] 원문: "결국 원고로서는 이 사건 각 결의의 무효확인을 구할 법률상 이익이 없다고 하지 않을 수 없다."

이 판결이 스스로 세운 법리로 증명함: liquidator_office
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "각 무효확인을 구한 데 대하여" -/
  f1 : w.suitKind = some .declare
  /-- [s10] 원문: "원고가 자신 및 소외 1을 이사에서 해임하고" -/
  f2 : w.matter = some .directorRemoval
  /-- [s11] 원문: "피고회사에 대하여 법원의 해산판결이 선고, 확정되어 해산등기가 마쳐졌고" -/
  f3 : w.dissolvedBy = some .court
  /-- [s11] 원문: "법원이 적법하게 그 청산인을 선임하여 그 취임등기까지 경료된 이상" -/
  f4 : w.courtLiquidator = some true

theorem holding (w : World) (hf : Findings w) : NoOfficeLeft w := by
  exact ⟨hf.f1, Or.inr (Or.inl hf.f2), hf.f3, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suitKind := some .declare
    matter := some .directorRemoval
    dissolvedBy := some .court
    courtLiquidator := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C91Da22131
