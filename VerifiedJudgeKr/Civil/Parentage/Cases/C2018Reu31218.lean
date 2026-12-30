import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 서울가법 2018-10-30 선고 2018르31218 (친생자관계부존재확인)

원문: precedent-kr `가사/하급심/서울가법_2018-10-30_2018르31218.md` (sha256 `b3c95372cedc4d15…`).
문장 대장: `docs/parent847/ledger/2018르31218.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C2018Reu31218

namespace I1

/-!
## 쟁점 2018르31218-1 — hold-out(사후 검증)

법원의 결론: 친생부인의 소를 거치지 않고 다툴 수 있다
[s40] 원문: "피고 2는 피고 1의 친생자로 추정되지 아니한다"

**미증명** (rule_gap): 법원은 동거의 결여가 없더라도 ① 혼인 파탄 ② 부자 사이 유대의 단절 ③ 유전자 검사에 의한 혈연 부존재가 모두 있으면 친생추정이 미치지 않는다고 했다(s37, s40). 규칙은 이 법리를 담지 않고, 혈연관계가 없다는 것만으로는 추정이 배제되지 않는다는 2016므2510의 법리를 따른다. 포태할 무렵의 별거나 왕래에 관한 인정사실도 없어 PresumptionOff를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s41] 원문: "친생자관계부존재확인의 소의 방법에 의하여 피고들 사이의 친생자관계의 부존재확인을 구하는 이 사건 소" -/
  f1 : w.suit = some .nonParentage
  /-- [s17] 원문: "피고 1은 2004. 8. 23. 원고와 혼인하였다" -/
  f2 : w.plaintiff = some .laterWife
  /-- [s41] 원문: "피고들 사이의 친생자관계의 부존재확인을 구하는 이 사건 소" -/
  f3 : w.defendant = some .livingParty
  /-- [s11] 원문: "피고 1과 소외 1은 1996. 4. 3. 혼인신고를 마친 법률상 부부였다" -/
  f4 : w.marriedOn = some 19960403
  /-- [s12] 원문: "소외 1은 피고 1과 혼인기간 중인 (생년월일 생략)피고 2를 출산하였다" -/
  f5 : w.bornByWife = true ∧ w.marriedAtBirth = true
  /-- [s16] 원문: "피고 1은 1998. 9. 4. 소외 1과 이혼하였고" -/
  f6 : w.marriageEnded = some 19980904
  /-- [s15] 원문: "유전자형 검사에서 피고 2가 피고 1의 친자가 될 수 없다는 결과가 나왔다" -/
  f7 : w.geneticallyUnrelated = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .nonParentage
    plaintiff := some .laterWife
    defendant := some .livingParty
    marriedOn := some 19960403
    bornByWife := true
    marriedAtBirth := true
    marriageEnded := some 19980904
    geneticallyUnrelated := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C2018Reu31218
