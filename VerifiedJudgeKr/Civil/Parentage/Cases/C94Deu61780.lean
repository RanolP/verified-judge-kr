import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 서울가법 1995-05-30 선고 94드61780 (친생자관계부존재확인)

원문: precedent-kr `가사/하급심/서울가법_1995-05-30_94드61780.md` (sha256 `6450fcdcffb2f84e…`).
문장 대장: `docs/parent847/ledger/94드61780.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C94Deu61780

namespace I1

/-!
## 쟁점 94드61780-1 — hold-out(사후 검증)

법원의 결론: 친생부인의 소를 거치지 않고 다툴 수 있다
[s164] 원문: "민법 제844조의 친생추정을 받지 아니한다"

**미증명** (rule_gap): 법원은 가정이 이미 파탄되었고 혈액형·유전자형이 배치되면 친생추정이 미치지 않는다고 했다(s144, s154~s164). 규칙은 동거의 결여만 배제 사유로 담고 있고, 혈연관계가 없다는 것만으로는 추정이 배제되지 않는다는 2016므2510의 법리를 따른다. 포태할 무렵의 별거를 인정한 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s166] 원문: "피고들 사이의 친생자관계의 부존재의 확인을 구할 이익이 있다고 할 것이므로 이 사건 소는 적법하다" -/
  f1 : w.suit = some .nonParentage ∧ w.defendant = some .livingParty
  /-- [s11] 원문: "1986. 8. 20. 혼인신고를 경료하였다" -/
  f2 : w.marriedOn = some 19860820
  /-- [s19] 원문: "원고는 1987. 4. 20.경 아들인 피고" -/
  f3 : w.plaintiff = some .motherWife ∧ w.bornByWife = true
  /-- [s169] 원문: "1987. 4. 20. 피고" -/
  f4 : w.childBorn = some 19870420
  /-- [s156] 원문: "1과의 혼인중 포태하여 혼인중 출생하였으나" -/
  f5 : w.conception = some .inMarriage ∧ w.marriedAtBirth = true
  /-- [s27] 원문: "1은 1992. 10. 5. 협의이혼하였다" -/
  f6 : w.marriageEnded = some 19921005
  /-- [s105] 원문: "2의 아버지일 가능성이 없다" -/
  f7 : w.geneticallyUnrelated = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ConceivedInMarriage w := by
  exact Or.inr ⟨hf.f3.2, 19860820, 19870420, hf.f2, hf.f4, by decide, Or.inl hf.f5.2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .nonParentage
    defendant := some .livingParty
    marriedOn := some 19860820
    plaintiff := some .motherWife
    bornByWife := true
    childBorn := some 19870420
    conception := some .inMarriage
    marriedAtBirth := true
    marriageEnded := some 19921005
    geneticallyUnrelated := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C94Deu61780
