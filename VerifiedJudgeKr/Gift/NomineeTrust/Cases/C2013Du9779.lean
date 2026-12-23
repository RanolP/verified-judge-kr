import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2013-10-17 선고 2013두9779 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-10-17_2013두9779.md` (sha256 `97d7524253857996…`).
문장 대장: `docs/gift45/ledger/2013두9779.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2013Du9779

namespace I1

/-!
## 쟁점 2013두9779-1 — 보정용

법원의 결론: 증여의제가 성립한다(과세 적법)
[s13] 원문: "원심의 이러한 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것) 제45조의2 제1항" -/
  f1 : w.lawBefore = some 8828
  /-- [s11] 원문: "주식회사 ○○○(이하 ‘이 사건 회사’라 한다) 발행의 주식 300,000주를 양수하고" -/
  f2 : w.asset = .share

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "경업금지의무를 회피하면서 동종 영업을 하기 위한 주된 목적 외에도 제2차 납세의무를 회피하려는 의도도 있었다고 보인다" -/
  a1 : w.avoidance
  /-- [s12] 원문: "원고의 명의를 빌려 이 사건 주식을 취득한 것으로 보이고" -/
  a2 : w.ownerDiffers

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ NoAvoidance w := by
  have _ := hf.f2
  have _ := ha.a2
  exact not_noAvoidance_of_avoidance w (by simp [Lacks, hf.f1]) ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8828
    asset := .share
    avoidance := True
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C2013Du9779
