import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 서울가법 2005-06-16 선고 2005르47 (인지)

원문: precedent-kr `가사/하급심/서울가법_2005-06-16_2005르47.md` (sha256 `6e88aef1c8a13420…`).
문장 대장: `docs/parent847/ledger/2005르47.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C2005Reu47

namespace I1

/-!
## 쟁점 2005르47-1 — hold-out(사후 검증)

법원의 결론: 친생부인의 소를 거치지 않고 다툴 수 있다
[s73] 원문: "민법 제844조 제1항에 의한 친생추정의 효력이 미치지 않는다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s88] 원문: "이 사건 인지청구" -/
  f1 : w.suit = some .recognition
  /-- [s20] 원문: "피고와 사이에서 원고를 출산하였다" -/
  f2 : w.plaintiff = some .child ∧ w.bornByWife = true
  /-- [s27] 원문: "소외 1의 보호하에 의식불명인 상태로 위 병원에 입원해 있는 상태이다" -/
  f3 : w.defendant = some .livingParty
  /-- [s17] 원문: "소외 2는 1987. 8. 29. 소외" -/
  f4 : w.marriedOn = some 19870829
  /-- [s18] 원문: "2003. 2. 14. 협의이혼신고를 마친" -/
  f5 : w.marriageEnded = some 20030214

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s69] 원문: "소외 3은 사실상 이혼한 상태에서 별거하고 있었던 것으로 보이므로" -/
  a1 : w.living = some .deFactoDivorced

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : OpenAction w := by
  exact ⟨Or.inr hf.f1, Or.inr (Or.inr (Or.inl (Or.inr (Or.inl ha.a1))))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .recognition
    plaintiff := some .child
    bornByWife := true
    defendant := some .livingParty
    marriedOn := some 19870829
    marriageEnded := some 20030214
    living := some .deFactoDivorced }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C2005Reu47
