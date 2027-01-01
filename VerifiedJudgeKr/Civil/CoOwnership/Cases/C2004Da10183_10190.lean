import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2004-07-22 선고 2004다10183_10190 (수입금분배등·소유권이전등기)

원문: precedent-kr `민사/대법원/대법원_2004-07-22_2004다10183_10190.md` (sha256 `5efb7dd4c7692290…`).
문장 대장: `docs/coown265/ledger/2004다10183_10190.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2004Da10183_10190

namespace I1

/-!
## 쟁점 2004다10183_10190-1 — hold-out(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s12] 원문: "피고들에 의한 행위는 이 사건 토지의 적법한 사용·수익이라는 이유로 이를 배척하였는바, 기록에 비추어 살펴보면, 원심의 판단은 정당한 것으로 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고(반소피고, 이하 '원고'라고만 한다)들과 피고(반소원고, 이하 '피고'라고만 한다)들 공유로 소유권이전등기가 경료되어 있는데" -/
  f1 : w.party = some .coOwner
  /-- [s10] 원문: "피고들은 합계 2748분의 1722.024 지분을 소유하고 있는 사실" -/
  f2 : w.backingShare = some (.frac 1722024 2748000)

theorem holding (w : World) (hf : Findings w) : ¬ w.useExceedsManagement → ¬ Exclusion w := by
  exact not_exclusion_of_backed w (Or.inl hf.f1) ⟨_, hf.f2, by simp [Holding.Majority, Share.Majority]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    party := some .coOwner
    backingShare := some (.frac 1722024 2748000) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2004다10183_10190-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s17] 원문: "합리적인 현물분할이 가능한지를 더 심리해 보지 아니한 채 대금분할을 명한 원심판결에는 재판에 의한 공유물분할에 관한 법리를 오해하여 심리를 다하지 아니한 위법이 있다"

**미증명** (court_undetermined): 원심이 든 사정만으로는 현물분할이 불가능하거나 가액이 현저히 줄 염려가 있다고 단정하기 어렵고 적절한 현물분할 방법을 찾기 어려운지 의문이라고만 했다(s16). 합리적인 현물분할이 가능한지 더 심리하라며 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "대금분할을 명한 원심판결" -/
  f1 : w.method = some .auction

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := some .auction }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CoOwnership.Cases.C2004Da10183_10190
