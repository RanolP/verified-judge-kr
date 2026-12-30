import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 1959-05-14 선고 4291민상359 (적자관계부존재확인)

원문: precedent-kr `민사/대법원/대법원_1959-05-14_4291민상359.md` (sha256 `f32198b6a95b540b…`).
문장 대장: `docs/parent847/ledger/4291민상359.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C4291MinSang359

namespace I1

/-!
## 쟁점 4291민상359-1 — 보정용

법원의 결론: 제소기간을 지켰거나 기간 제한이 없다
[s4] 원문: "그 소에 관한 제소기간의 제한을 받지 않으며"

**미증명** (rule_gap): 1960. 1. 1. 전 의용민법 제825조와 인사소송법 제29조가 적용된 사건으로, 규칙이 다루지 않는 범위다. 규칙의 NoPeriod는 현행 제865조에 따라 살아 있는 당사자가 피고일 것을 요구하는데, 피고가 누구인지(살아 있는 친자관계 당사자인지) 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s4] 원문: "친자관계의 부존재 확인의 소의 일종으로서 법률상 이를 확인할 이익이 있는 것이다 그리고 기록에 의하면 본소는 전시 양자 중 후자에 속함이 명백하고" -/
  f1 : w.suit = some .nonParentage
  /-- [s4] 원문: "처가 자기의 출생자가 아니고 부와 타녀와의 간에 출생한 자를 처의 자로 호적상 계출한 자에 대하여 자기의 실자가 아니고 서자인 확인을 소구하는 소는 전시 부인의 소와 전연 그 성질을 달리하는 것으로 그 소에 관한 제소기간의 제한을 받지 않으며 친자관계의 부존재 확인의 소의 일종으로서 법률상 이를 확인할 이익이 있는 것이다 그리고 기록에 의하면 본소는 전시 양자 중 후자에 속함이 명백하고" -/
  f2 : w.conception = some .notByWife

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : clockOf w ≠ some .ground847 := by
  simp only [clockOf, hf.f1]
  split <;> simp

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .nonParentage
    conception := some .notByWife }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C4291MinSang359
