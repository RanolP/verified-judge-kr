import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2001-11-27 선고 2000다33638_33645 (건물철거등·소유권이전등기)

원문: precedent-kr `민사/대법원/대법원_2001-11-27_2000다33638_33645.md` (sha256 `989aba9f6992021e…`).
문장 대장: `docs/coown265/ledger/2000다33638_33645.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2000Da33638_33645

namespace I1

/-!
## 쟁점 2000다33638_33645-1 — 보정용

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s17] 원문: "소수지분권자가 될 원고는 과반수 지분권자가 될 피고에 대하여 이 사건 계쟁 토지의 인도와 지상 건물 부분의 철거를 구할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "피고가 이 사건 계쟁 토지를 원고와의 협의 없이 배타적으로 점유·사용하고 있으므로" -/
  f1 : w.exclusive = some true
  /-- [s17] 원문: "그 중 165/287 지분에 관한" -/
  f2 : w.prescribedShare = some (.frac 165 287)
  /-- [s12] 원문: "단독소유자가 됨으로써 취득한 122/287 지분은 피고의 취득시효가 완성된 후 시효취득에 따른 소유권이전등기를 경료하기 전에" -/
  f3 : w.residualShare = some (.frac 122 287)
  /-- [s12] 원문: "위 165㎡ 부분토지의 일부인 이 사건 계쟁 토지 9㎡를 위 (주소 2 생략) 대지의 일부로 믿고" -/
  f4 : w.believedOwn = some true
  /-- [s12] 원문: "20년간 계속 점유하여" -/
  f5 : w.possessedYears = some 20
  /-- [s17] 원문: "20년 이상 평온·공연하게" -/
  f6 : w.peaceful = some true

theorem holding (w : World) (hf : Findings w) : ¬ w.useExceedsManagement → PrescriberKeeps w := by
  intro h
  exact ⟨hf.f1, ⟨hf.f4, hf.f6, _, hf.f5, by decide⟩, ⟨_, hf.f2, by simp [Holding.Majority, Share.Majority]⟩,
    ⟨_, hf.f3, by simp [Holding.Minority, Share.Minority]⟩, h⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    exclusive := some true
    prescribedShare := some (.frac 165 287)
    residualShare := some (.frac 122 287)
    believedOwn := some true
    possessedYears := some 20
    peaceful := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2000Da33638_33645
