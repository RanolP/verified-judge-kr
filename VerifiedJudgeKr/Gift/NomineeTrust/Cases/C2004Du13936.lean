import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2006-05-25 선고 2004두13936 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-05-25_2004두13936.md` (sha256 `770d4f76a80686a1…`).
문장 대장: `docs/gift45/ledger/2004두13936.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2004Du13936

namespace I1

/-!
## 쟁점 2004두13936-1 — 보정용

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s14] 원문: "구 상속세 및 증여세법 제41조의2 제1항을 적용하여 한 이 사건 증여세 부과처분이 위법하다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: avoidance_incidental
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 상속세 및 증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것) 제41조의2 제1항" -/
  f1 : w.lawBefore = some 6780
  /-- [s12] 원문: "주식회사 세세무역(이하 ‘세세무역’이라 한다) 발행의 이 사건 주식" -/
  f2 : w.asset = .share

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "이 사건 주식을 명의신탁하게 된 것은 당시 브라질 영주권자인 자신이 주식회사 세세무역(이하 ‘세세무역’이라 한다) 발행의 이 사건 주식을 취득하여 세세무역의 공동대표이사로 취임할 경우 발생하는 회사업무처리 절차상의 번거로움을 피하기 위한 것이었음이 인정되고" -/
  a1 : w.reason = .other
  /-- [s12] 원문: "세세무역이 한 번도 이익배당을 실시한 적이 없어 이 사건 주식의 명의신탁으로 인하여 회피된 종합소득세가 없을 뿐 아니라 설령 세세무역이 이익배당을 실시하였다고 하더라도 사실상 경감될 수 있는 종합소득세가 적은 액수에 불과한" -/
  a2 : w.saving = .minor

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excepted w := by
  exact excepted_of_no_avoidance w (by simp [Has, hf.f1]) (by simp [ha.a1, ha.a2])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6780
    asset := .share
    reason := .other
    saving := .minor }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C2004Du13936
