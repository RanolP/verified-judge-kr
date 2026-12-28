import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 1985-05-28 선고 84다카2188 (대여금)

원문: precedent-kr `민사/대법원/대법원_1985-05-28_84다카2188.md` (sha256 `991e1e3571293a91…`).
문장 대장: `docs/coown265/ledger/84다카2188.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C84DaKa2188

namespace I1

/-!
## 쟁점 84다카2188-1 — 보정용

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s11] 원문: "원고들 두 사람만이 매매예약완결권을 행사하고 원고들 두 사람만에 의하여 소유권이전의 본등기절차의 이행을 구하는 이 사건 소는 이 점에서 부적법하다"

**미증명** (rule_gap): 순환: 예약완결권의 행사가 준공유자 전원이 해야 하는 처분행위인지, 일부가 할 수 있는 보존행위인지가 바로 판단한 점이어서 처분행위라는 판단(s9)을 isDisposal로 받을 수 없다. 규칙에는 예약완결권의 준공유와 행사에 관한 법리가 없다. 이 판결의 견해는 대법원 2012. 2. 16. 선고 2010다82530 전원합의체 판결로 그와 저촉되는 한도에서 변경되었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고들 두 사람만이 매매예약완결권을 행사하고" -/
  f1 : w.act = some .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .other }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C84DaKa2188
