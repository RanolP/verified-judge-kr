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
  /-- [s13] 원문: "원고 김영애의 이 사건 주식 명의신탁에 조세회피목적이 없었다고 보아" -/
  a1 : ¬ w.avoidance
  /-- [s12] 원문: "원고 김영애가 이 사건 주식을 명의신탁하게 된 것은" -/
  a2 : w.ownerDiffers

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excepted w := by
  have _ := hf.f2
  have _ := ha.a2
  exact excepted_of_no_avoidance w (by simp [Has, hf.f1]) ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6780
    asset := .share
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C2004Du13936
