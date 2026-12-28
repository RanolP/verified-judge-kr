import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 부산지방법원 가정지원 2009-04-14 선고 2008드단5444 (친생자관계존부확인)

원문: precedent-kr `민사/하급심/부산지방법원 가정지원_2009-04-14_2008드단5444.md` (sha256 `949ac1713d5dd317…`).
문장 대장: `docs/parent847/ledger/2008드단5444.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C2008DeuDan5444

namespace I1

/-!
## 쟁점 2008드단5444-1 — 보정용

법원의 결론: 제소기간을 지켰거나 기간 제한이 없다
[s51] 원문: "검사는 이 사건 소송의 피고로 될 수 없어 제척기간의 제한을 받지 않는다고 할 것이므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s49] 원문: "이 사건 친생자부존재확인 소송은" -/
  f1 : w.suit = some .nonParentage
  /-- [s51] 원문: "생존자인 피고 사이에 각 친생자관계가 존재하지 아니함을 확인하기 위하여 제기한 것" -/
  f2 : w.defendant = some .livingParty
  /-- [s49] 원문: "제3자인 원고" -/
  f3 : w.plaintiff = some .third

theorem holding (w : World) (hf : Findings w) : NoPeriod w := by
  exact Or.inl ⟨Or.inr (Or.inl hf.f1), hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .nonParentage
    defendant := some .livingParty
    plaintiff := some .third }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C2008DeuDan5444
