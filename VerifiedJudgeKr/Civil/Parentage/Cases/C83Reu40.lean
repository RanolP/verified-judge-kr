import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대구고등법원 1984-04-12 선고 83르40 (친생자관계부존재확인청구사건)

원문: precedent-kr `가사/하급심/대구고등법원_1984-04-12_83르40.md` (sha256 `6dbdb29c7207c4cf…`).
문장 대장: `docs/parent847/ledger/83르40.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C83Reu40

namespace I1

/-!
## 쟁점 83르40-1 — hold-out(사후 검증)

법원의 결론: 친생부인의 소를 거치지 않고 다툴 수 있다
[s62] 원문: "10의 자로서 추정되지 못한다고 할 것이므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s58] 원문: "10을 만난 사실조차 없었던 사실을 인정할 수 있고" -/
  f1 : w.living = some .apartNoContact
  /-- [s55] 원문: "1949. 12. 15. 혼인신고한 이래" -/
  f2 : w.marriedOn = some 19491215
  /-- [s55] 원문: "1966. 7. 30. 이혼심판에 의하여 이혼될 때까지" -/
  f3 : w.marriageEnded = some 19660730
  /-- [s35] 원문: "1958. 9. 6. 피청구인이 출생하게 되었던 바" -/
  f4 : w.childBorn = some 19580906
  /-- [s61] 원문: "2가 위 별거기간 동안에 다른 남자와 관계하여 출산한 피청구인" -/
  f5 : w.bornByWife = true

theorem holding (w : World) (hf : Findings w) : PresumptionOff w := by
  exact Or.inr (Or.inr (Or.inl (Or.inr (Or.inr hf.f1))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    living := some .apartNoContact
    marriedOn := some 19491215
    marriageEnded := some 19660730
    childBorn := some 19580906
    bornByWife := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C83Reu40
