import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 서울가법 2016-09-21 선고 2015르1490 (친생자관계부존재확인)

원문: precedent-kr `가사/하급심/서울가법_2016-09-21_2015르1490.md` (sha256 `ebc827d34bec06f0…`).
문장 대장: `docs/parent847/ledger/2015르1490.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C2015Reu1490

namespace I1

/-!
## 쟁점 2015르1490-1 — hold-out(사후 검증)

법원의 결론: 그 소(청구)는 허용되지 않는다
[s59] 원문: "피고 1은 민법 제844조 제1항에 의하여 원고의 친생자로 추정되므로, 민법 제865조 소정의 친생자관계부존재확인의 소에 의하여 그 친생자관계의 부존재확인을 구하는 것은 부적법하다"

**미증명** (no_facts): 추정의 요건을 갖추었다는 것까지는 서지만(부분 증명), 소가 허용되지 않는다는 결론에는 추정을 깨뜨린 확정판결·확정심판이 없고 허가로 풀리지도 않았다는 사실이 있어야 한다. 판결문에 그런 재판·허가가 없다는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s59] 원문: "민법 제865조 소정의 친생자관계부존재확인의 소에 의하여 그 친생자관계의 부존재확인을 구하는 것" -/
  f1 : w.suit = some .nonParentage
  /-- [s11] 원문: "원고는 소외인과 1985. 8. 2. 혼인신고를 마친 법률상 부부이다" -/
  f2 : w.plaintiff = some .husband ∧ w.marriedOn = some 19850802
  /-- [s16] 원문: "소외인은 1993. 3. 20. ○○○병원에서 피고 1을 출산하였고" -/
  f3 : w.bornByWife = true ∧ w.childBorn = some 19930320
  /-- [s25] 원문: "2015. 10. 30. 원고와 소외인이 이혼하기로 하는 등의 내용으로 조정이 성립하였다" -/
  f4 : w.marriageEnded = some 20151030
  /-- [s21] 원문: "원고와 소외인은 혼인 이후 이 사건 소 제기 무렵까지 피고들과 함께 동거해 왔다" -/
  f5 : w.living = some .together
  /-- [s23] 원문: "원고는 2013. 9. 26. 이 사건 소를 제기하였다" -/
  f6 : w.filedFrom = some 20130926 ∧ w.filedBy = some 20130926
  /-- [s26] 원문: "원고와 피고 1은 유전학적으로 부녀관계에 있다고 볼 수 없고" -/
  f7 : w.geneticallyUnrelated = true
  /-- [s58] 원문: "제3자로부터 정자를 제공받아 시험관시술을 통한 인공수정의 방법으로 피고 1을 임신, 출산하였음을 인정할 수 있다" -/
  f8 : w.conception = some .donorInMarriage
  /-- [s58] 원문: "소외인은 원고의 동의를 얻어 제3자로부터 정자를 제공받아 시험관시술을 통한 인공수정의 방법으로 피고 1을 임신, 출산하였음을 인정할 수 있다" -/
  f9 : w.donorConsent = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Presumed w := by
  exact presumed_of_donor w hf.f8 (Or.inl hf.f5) hf.f9

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .nonParentage
    plaintiff := some .husband
    marriedOn := some 19850802
    bornByWife := true
    childBorn := some 19930320
    marriageEnded := some 20151030
    living := some .together
    filedFrom := some 20130926
    filedBy := some 20130926
    geneticallyUnrelated := true
    conception := some .donorInMarriage
    donorConsent := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C2015Reu1490
