import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 1984-09-25 선고 84므84 (친생자관계부존재확인)

원문: precedent-kr `가사/대법원/대법원_1984-09-25_84므84.md` (sha256 `bbea4fda839a9684…`).
문장 대장: `docs/parent847/ledger/84므84.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C84Meu84

namespace I1

/-!
## 쟁점 84므84-1 — hold-out(사후 검증)

법원의 결론: 그 소(청구)는 허용되지 않는다
[s12] 원문: "원심이 같은 취지에서 청구인의 이 사건 심판청구의 소를 각하한 조처는 정당하다."

**미증명** (no_facts): 판결문은 친생자로 추정되는 경우 부존재확인의 소를 낼 수 없다는 법리와 원심의 각하가 정당하다는 판단만 적었다. 혼인 중 포태(또는 혼인일·출생일), 포태 무렵의 동거, 친생부인 판결의 유무를 인정한 구절이 없어 Presumed도 WrongAction도 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "청구인과 피청구인 사이에 친생자관계 부존재확인청구를 받아들이지 아니한 원심판결" -/
  f1 : w.suit = some .nonParentage
  /-- [s13] 원문: "청구인과 피청구인 사이에 친생자관계 부존재확인청구를 받아들이지 아니한 원심판결" -/
  f2 : w.defendant = some .livingParty

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .nonParentage
    defendant := some .livingParty }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C84Meu84
