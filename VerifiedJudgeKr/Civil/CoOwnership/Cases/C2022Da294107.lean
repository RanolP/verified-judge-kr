import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2023-06-29 선고 2022다294107 (공유물분할)

원문: precedent-kr `민사/대법원/대법원_2023-06-29_2022다294107.md` (sha256 `6699a383681ba4b0…`).
문장 대장: `docs/coown265/ledger/2022다294107.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2022Da294107

namespace I1

/-!
## 쟁점 2022다294107-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s29] 원문: "불가피하게 경매에 의한 대금분할을 할 수밖에 없는 상황이라고 보이지 아니함은 물론"

**미증명** (other): 순환: 경매분할이 위법하다는 결론에는 ¬ inKindImpracticable와 ¬ severeLoss가 필요한데, 현물분할에 별다른 장애가 없고(s24) 가액이 현저히 감손될 염려가 있는 경우로 볼 수 없다(s25)는 판단이 바로 이 쟁점에서 다툰 점이다. 분묘·맹지·선하지·면적 같은 개별 사실에서 그 평가를 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "경매에 의한 대금분할 방법에 따른 공유물분할을 명하였다" -/
  f1 : w.method = some .auction
  /-- [s17] 원문: "원고와 피고 2가 각 5/35 지분을" -/
  f2 : w.claimantCoOwner = some true
  /-- [s17] 원문: "원고와 피고 2가 각 5/35 지분을" -/
  f3 : w.claimantShare = some (.frac 5 35)

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := some .auction
    claimantCoOwner := some true
    claimantShare := some (.frac 5 35) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2022Da294107
