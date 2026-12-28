import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2023-06-29 선고 2023다217916 (공유물분할[현물분할 원칙의 예외로서 경매분할을 명할 수 있는 경우에 해당하는지 여부에 관한 판단기준])

원문: precedent-kr `민사/대법원/대법원_2023-06-29_2023다217916.md` (sha256 `a87e88e5e9ee35cf…`).
문장 대장: `docs/coown265/ledger/2023다217916.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2023Da217916

namespace I1

/-!
## 쟁점 2023다217916-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s26] 원문: "단순히 물리적으로 분할할 수 없다는 사정만으로 현물분할을 할 수 없다거나 현물분할을 하면 현저히 그 가액이 감손될 염려가 있는 경우에 해당한다고 볼 수 없다"

**미증명** (other): 순환: 원심이 명한 경매분할이 위법하다는 결론(MethodUnlawful)에는 현물분할이 곤란하지 않고 가액이 현저히 줄 염려도 없다는 평가(¬ inKindImpracticable, ¬ severeLoss)가 필요한데, 그것이 바로 이 쟁점에서 다툰 점에 대한 법원의 판단(s26)이다. 거주 현황·지분 비율·당사자의 희망 같은 개별 사실에서 그 평가를 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "경매에 의한 대금분할 방법에 따른 공유물분할을 명하였다" -/
  f1 : w.method = some .auction
  /-- [s21] 원문: "원고들의 공유 지분은 합계 4/13" -/
  f2 : w.claimantCoOwner = some true
  /-- [s21] 원문: "원고들의 공유 지분은 합계 4/13" -/
  f3 : w.claimantShare = some (.frac 4 13)
  /-- [s24] 원문: "분할 방법에 대한 합의가 이루어지지 않았으나" -/
  f4 : w.agreementReached = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := some .auction
    claimantCoOwner := some true
    claimantShare := some (.frac 4 13)
    agreementReached := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2023Da217916
