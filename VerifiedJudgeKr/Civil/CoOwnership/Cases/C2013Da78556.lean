import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2014-01-29 선고 2013다78556 (공유물분할)

원문: precedent-kr `민사/대법원/대법원_2014-01-29_2013다78556.md` (sha256 `244aef074be87e79…`).
문장 대장: `docs/coown265/ledger/2013다78556.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2013Da78556

namespace I1

/-!
## 쟁점 2013다78556-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s14] 원문: "이 사건 소송의 당사자가 되었어야 함에도 그렇지 못하였으므로 이 사건 소송 전부가 부적법하게 되었다"

이 판결이 스스로 세운 법리로 증명함: necessary_parties
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고 승계참가인으로부터 일부 지분이전등기를 경료받은 소외 2 등이나 원고 승계참가인으로부터 일부 지분이전등기를 경료받은 자들로부터 재차 일부 지분이전등기를 경료받은 주식회사 무궁화신탁이 원심 변론종결일 이전에 승계참가나 소송인수 등의 방식으로 당해 소송의 당사자가 된 적은 없는 사실" -/
  f1 : w.allParties = some false

theorem holding (w : World) (hf : Findings w) : PartitionBarred w := by
  exact Or.inr (Or.inr hf.f1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    allParties := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2013Da78556
