import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2004-04-16 선고 2002도5721 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2004-04-16_2002도5721.md` (sha256 `2cbd290d2c890852…`).
문장 대장: `docs/wage36/ledger/2002도5721.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2002Do5721

namespace I1

/-!
## 쟁점 2002도5721-1 — 보정용

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s12] 원문: "대외적으로는 피고인만이 권리를 취득하고 의무를 부담하는 것이고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "근로기준법 제36조의 책임" -/
  f1 : w.charge = .lsa
  /-- [s12] 원문: "피고인은 1997. 3. 25. 그 소유의 건물에서 ‘B’라는 상호로 스포츠센타를 개업한 이래 2000. 1. 31. 폐업신고를 할 때까지 자신의 명의로 사업자등록을 유지하였고, 이 사건 근로자들을 자신이 채용하였으며" -/
  f2 : w.role = some .owner
  /-- [s15] 원문: "이 사건 근로자들은 피고인과의 합의에 의하여 2000. 2. 3. 퇴직하였다고 볼 것이므로" -/
  f3 : w.endKind = some .retire
  /-- [s15] 원문: "이 사건 근로자들은 피고인과의 합의에 의하여 2000. 2. 3. 퇴직하였다고 볼 것이므로" -/
  f4 : w.endDate = some 20000203

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "피고인은 2000. 2. 3.부터 14일 내에 근로자들에게 미지급 임금 및 퇴직금을 지급할 의무가 있고" -/
  a1 : w.owed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Employer w := by
  have _ := hf.f1
  have _ := hf.f3
  have _ := hf.f4
  have _ := ha.a1
  exact Or.inl hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .owner
    endKind := some .retire
    endDate := some 20000203
    owed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2002Do5721
