import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2011-03-24 선고 2010두24104 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-03-24_2010두24104.md` (sha256 `8bace67cdf27000e…`).
문장 대장: `docs/gift45/ledger/2010두24104.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2010Du24104

namespace I1

/-!
## 쟁점 2010두24104-1 — 보정용

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s10] 원문: "원심의 판단은 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: avoidance_incidental
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것) 제45조의2 제1항" -/
  f1 : w.lawBefore = some 8828
  /-- [s9] 원문: "이 사건 주식의 명의신탁은" -/
  f2 : w.asset = .share

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "종전의 명의신탁을 해지하고 명의신탁자인 소외 1 앞으로 명의를 회복하는 데 따른 번잡한 절차를 회피하고자 하는 목적이 있었다고 볼 것이고" -/
  a1 : w.reason = .other
  /-- [s9] 원문: "그 명의신탁에 부수하여 소외 1이 회피할 수 있는 조세는 양도소득세 정도인데 그 액수가 미미한" -/
  a2 : w.saving = .minor

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excepted w := by
  exact excepted_of_no_avoidance w (by simp [Has, hf.f1]) (by simp [ha.a1, ha.a2])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8828
    asset := .share
    reason := .other
    saving := .minor }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C2010Du24104
