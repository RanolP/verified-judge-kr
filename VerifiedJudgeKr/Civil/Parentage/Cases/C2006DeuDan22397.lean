import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대구지법 가정지원 2007-08-23 선고 2006드단22397 (친생부인)

원문: precedent-kr `가사/하급심/대구지법 가정지원_2007-08-23_2006드단22397.md` (sha256 `2eac6ed7b8d3ecbc…`).
문장 대장: `docs/parent847/ledger/2006드단22397.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C2006DeuDan22397

namespace I1

/-!
## 쟁점 2006드단22397-1 — hold-out(사후 검증)

법원의 결론: 그 소(청구)는 허용되지 않는다
[s41] 원문: "다시 피고에 대한 친생을 부인하는 것은 신의칙에 반한다"

**미증명** (rule_gap): 법원은 남편이 제3자 정자에 의한 인공수정에 동의하고 책임을 지기로 했으므로 친생부인이 신의칙에 반한다고 했다. 규칙에는 인공수정 동의·승인(제852조)·신의칙으로 친생부인권을 막는 법리가 없다. 제소기간은 법원이 판단하지 않았고 소를 낸 날도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s43] 원문: "피고에 대하여 친생부인의 소를 제기할 수 있음을 전제로 하는 원고의 이 사건 청구" -/
  f1 : w.suit = some .denial
  /-- [s13] 원문: "원고가 그의 자로 신고함에 따라 원고의 호적에" -/
  f2 : w.plaintiff = some .husband
  /-- [s21] 원문: "소외인과 생활하고 있다" -/
  f3 : w.defendant = some .livingParty
  /-- [s11] 원문: "소외인과 1981. 11. 23. 혼인신고를 마친 후" -/
  f4 : w.marriedOn = some 19811123
  /-- [s11] 원문: "2002. 10. 7. 이혼하였다" -/
  f5 : w.marriageEnded = some 20021007
  /-- [s13] 원문: "소외인과 사이에 1996. 5. 4. 출생한 것으로" -/
  f6 : w.childBorn = some 19960504
  /-- [s40] 원문: "소외인이 다른 사람의 정자를 공여받아 인공수정을 통하여 피고를 출산하는 것" -/
  f7 : w.bornByWife = true
  /-- [s39] 원문: "원고와 피고 사이에 혈연에 의한 부자관계가 성립되지 않는다고 하더라도" -/
  f8 : w.geneticallyUnrelated = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ConceivedInMarriage w := by
  exact Or.inr ⟨hf.f7, 19811123, 19960504, hf.f4, hf.f6, by decide, Or.inr ⟨20021007, hf.f5, by decide⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .denial,
    plaintiff := some .husband,
    defendant := some .livingParty,
    marriedOn := some 19811123,
    marriageEnded := some 20021007,
    childBorn := some 19960504,
    bornByWife := true,
    geneticallyUnrelated := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C2006DeuDan22397
