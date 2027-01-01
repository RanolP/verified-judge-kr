import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2023-02-02 선고 2021다271909 (소유권이전등기)

원문: precedent-kr `민사/대법원/대법원_2023-02-02_2021다271909.md` (sha256 `b06848097514fabf…`).
문장 대장: `docs/rent21/ledger/2021다271909.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2021Da271909

namespace I1

/-!
## 쟁점 2021다271909-1 — 보정용

법원의 결론: 우선 분양전환 대상자가 아니다
[s25] 원문: "이에 따른 우선 분양전환 대상자가 될 수 없다"

이 판결이 스스로 세운 법리로 증명함: first_come_scope
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "원고는 부적격으로 당첨취소된 이 사건 아파트에 새롭게 입주자로 선정되어 임대차계약을 체결하였다" -/
  f1 : w.route = some .afterCancel
  /-- [s8] 원문: "원고는 2007. 6. 29.경부터 아산시에 있는 아파트를 소유하고 있었다" -/
  f2 : w.ownedAtStart = some true

theorem holding (w : World) (hf : Findings w) : ¬ HomelessTrack w := by
  exact not_track_of_startOwned w hf.f1 (by decide) (fun h => nomatch h) hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    route := some .afterCancel
    ownedAtStart := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RentalConversion.Cases.C2021Da271909
