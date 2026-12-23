import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2014-09-04 선고 2009두10840 (양도소득세감액경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-09-04_2009두10840.md` (sha256 `9ad33459005c49fa…`).
문장 대장: `docs/pit104/ledger/2009두10840.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C2009Du10840

namespace I1

/-!
## 쟁점 2009두10840-1 — 보정용

법원의 결론: 처분이 적용한 세율 구분을 적용할 수 없다(위법)
[s10] 원문: "이 사건 주택의 양도에 대하여는 1세대 3주택 중과세율을 적용할 수 없다고 함이 상당하다"

이 판결이 스스로 세운 법리로 증명함: marriage_transient
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "‘1세대 3주택 이상에 해당하는 주택’의 양도에 대한 중과세율인 60%(이하 ‘1세대 3주택 중과세율’이라 한다)를 적용하여 피고에게 양도소득세를 신고·납부한 사실" -/
  f1 : w.applied = .multiHouse 3
  /-- [s7] 원문: "2005. 2. 4. 다른 1주택 보유자인 소외인과 혼인한 사실" -/
  f2 : w.marriageDate = some 20050204
  /-- [s7] 원문: "이 사건 제1 주택이 서울중앙지방법원의 임의경매절차에서 2005. 12. 13. 매각" -/
  f3 : w.transferDate = some 20051213
  /-- [s10] 원문: "2주택 보유자인 원고가 다른 1주택 보유자와 혼인하여 1세대 3주택자가 된 지 10개월여 만에 이 사건 주택을 양도하였는바" -/
  f4 : w.houses = some 3
  /-- [s7] 원문: "다른 1주택 보유자인 소외인과 혼인" -/
  f5 : w.spouseAtMarriage = 1

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "혼인하여 1세대 3주택자가 된 지 10개월여 만에 이 사건 주택을 양도하였는바, 이와 같이 혼인으로 일시적으로 3주택자가 된 경우" -/
  a1 : w.marriageTransient

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excepted w := by
  rw [excepted_multiHouse hf.f1]
  refine Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, 3, 20050204, 20051213, hf.f4, hf.f2, hf.f3, by decide, ?_, ?_, ha.a1⟩)))
  · simp [hf.f5]
  · simp [hf.f5]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    applied := .multiHouse 3
    marriageDate := some 20050204
    transferDate := some 20051213
    houses := some 3
    spouseAtMarriage := 1
    marriageTransient := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C2009Du10840
