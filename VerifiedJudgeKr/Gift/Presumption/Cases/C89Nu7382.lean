import VerifiedJudgeKr.Gift.Presumption.Rules

/-!
# 대법원 1990-03-13 선고 89누7382 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-03-13_89누7382.md` (sha256 `a38a273b43f79afa…`).
문장 대장: `docs/gift44/ledger/89누7382.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Presumption.Cases.C89Nu7382

namespace I1

/-!
## 쟁점 89누7382-1 — hold-out(사후 검증)

법원의 결론: 증여로 추정된다(추정 요건을 갖췄다)
[s8] 원문: "원심의 사실인정과 판단은 정당하고 거기에 소론과 같은 채증법칙위반이나 "양도자의 친지"에 관한 법리오해의 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: acquaintance_at_transfer
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제34조 제2항" -/
  f1 : w.statute = .inheritanceTaxAct
  /-- [s8] 원문: "원고가 1987.4.24. 소외 1로부터 이 사건 부동산을 매수한 사실" -/
  f2 : w.transferDate = 19870424
  /-- [s8] 원문: "소외인이 1986.7.3. 위 소외 1에게 매도한 사실" -/
  f3 : w.firstTransferDate = 19860703
  /-- [s8] 원문: "이 사건 부동산은 원래 원고의 남편인 소외 2의 소유이던 것" -/
  f4 : w.transferee = .spouse

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "위 소외 1과 소외 2는 동일직장관계에 있었을 뿐 아니라 그 등기이전의 경위에 비추어 두 사람이 친한 사실이 객관적으로 명백한 때에 해당한다고 보기에 충분하다" -/
  a1 : w.closeAtTransfer

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ w.securityTransfer → Presumed44 w := by
  intro hs
  exact Or.inr ⟨Or.inr ⟨hf.f1, ha.a1⟩, by simp [hf.f4, SpouseOrLineal], by simp [Within3y, hf.f2, hf.f3], hs⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    statute := .inheritanceTaxAct
    transferDate := 19870424
    firstTransferDate := 19860703
    transferee := .spouse
    closeAtTransfer := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Presumption.Cases.C89Nu7382
