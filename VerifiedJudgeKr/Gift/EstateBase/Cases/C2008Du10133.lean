import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 2010-12-09 선고 2008두10133 (상속세경정청구)

원문: precedent-kr `세무/대법원/대법원_2010-12-09_2008두10133.md` (sha256 `5fa2c72cbcb35227…`).
문장 대장: `docs/inh13/ledger/2008두10133.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C2008Du10133

namespace I1

/-!
## 쟁점 2008두10133-1 — 보정용

법원의 결론: 그 항목 때문에 처분이 (적어도 일부) 위법하다(가산·산입할 수 없거나 공제하여야 한다)
[s16] 원문: "이러한 망인의 연대보증채무의 확정은 구 국세기본법 제45조의2 제2항 제1호 소정의 후발적 경정청구사유에 해당한다고 봄이 상당하다"

이 판결이 스스로 세운 법리로 증명함: later_correction
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "소외 주식회사의 이 사건 제1, 2 대출금채무를 연대보증한 사실" -/
  f1 : w.item = .guaranty
  /-- [s15] 원문: "망인과 원고 2는 1994. 11. 22.과 1996. 2. 28. 변제기가 2002. 11. 16.과 2004. 2. 27.로 정해진 소외 주식회사의 이 사건 제1, 2 대출금채무를 연대보증한 사실, 망인은 1997. 9. 13. 사망하였는데, 당시 이 사건 제1, 2 대출금채무는 아직 변제기가 도래하지 아니하였고" -/
  f2 : w.owed = true
  /-- [s15] 원문: "2004. 9. 13. 위 판결이 그대로 확정된 사실" -/
  f3 : w.creditorJudgmentFinal = true
  /-- [s15] 원문: "망인은 1997. 9. 13. 사망하였는데" -/
  f4 : w.death = some 19970913
  /-- [m1] 원문: "구 상속세 및 증여세법(2005. 7. 13. 법률 제7580호로 개정되기 전의 것) 제14조 제1항 제3호" -/
  f5 : w.lawBefore = some 7580
  /-- [s15] 원문: "원고들은 1998. 3. 12. 상속세 과세표준 및 세액을 신고하면서 망인의 위 연대보증채무를 상속재산의 가액에서 공제하지 아니하였고, 피고도 1999. 8. 5. 이를 토대로 원고들에게 당초 상속세 부과처분을 한 사실" -/
  f6 : w.deductedAtFirst = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "소외 주식회사가 2000. 9. 30. 부도를 내고 폐업하여 변제불능의 무자력 상태가 되자" -/
  a1 : w.laterNoRecourse

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : LaterCorrection w := by
  exact ⟨hf.f1, hf.f2, hf.f6, hf.f3, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .guaranty
    owed := true
    creditorJudgmentFinal := true
    death := some 19970913
    lawBefore := some 7580
    laterNoRecourse := True
    deductedAtFirst := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.EstateBase.Cases.C2008Du10133
