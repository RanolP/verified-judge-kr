import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2015-03-26 선고 2014다233428 (공유물분할)

원문: precedent-kr `민사/대법원/대법원_2015-03-26_2014다233428.md` (sha256 `837ef534e291e6a9…`).
문장 대장: `docs/coown265/ledger/2014다233428.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2014Da233428

namespace I1

/-!
## 쟁점 2014다233428-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s12] 원문: "이러한 원심의 조치에는 공유물분할에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있고"

**미증명** (rule_gap): 이 판결은 분할을 청구한 쪽이 아니라 그 상대방인 피고들이 원하지 않는데도 피고들끼리 공유로 남긴 것을 위법하다고 했다(s8, s9). 규칙의 leavesClaimantCoOwned·consentsToRemain은 '분할을 구하는 공유자'에 관한 필드여서 피고들의 사정을 담지 못한다. 분할을 구한 원고 쪽은 스스로 그 방법을 구해 공유로 남는 데 동의한 경우다. 피고들의 반대를 consentsToRemain = some false로 옮기면 필드의 뜻과 다르다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 건물을 이 사건 분할방법으로 현물분할함이 타당하다고 판단하였다" -/
  f1 : w.method = some .inKind
  /-- [s9] 원문: "(가), (나) 부분은 원고(선정당사자)와 선정자들의 공유로" -/
  f2 : w.leavesClaimantCoOwned = some true
  /-- [s9] 원문: "원고(선정당사자)가 구하는 이 사건 건물의 분할방법" -/
  f3 : w.consentsToRemain = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := some .inKind
    leavesClaimantCoOwned := some true
    consentsToRemain := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2014Da233428
