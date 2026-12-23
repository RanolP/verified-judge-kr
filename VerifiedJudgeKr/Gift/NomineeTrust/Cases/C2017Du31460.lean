import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2017-05-30 선고 2017두31460 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-05-30_2017두31460.md` (sha256 `eebbfa98f0279c8c…`).
문장 대장: `docs/gift45/ledger/2017두31460.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2017Du31460

namespace I1

/-!
## 쟁점 2017두31460-1 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s10] 원문: "이러한 원심의 판단에는 명의신탁 증여의제규정의 적용요건에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 개정되기 전의 것) 제45조의2 제1항" -/
  f1 : w.lawBefore = some 9916
  /-- [s8] 원문: "기륭전자 발행 기명식 보통주식 4,984,436주(이하 ‘이 사건 주식’이라고 한다)를 양수하였고" -/
  f2 : w.asset = .share

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이 사건 주식의 실제소유자는 원고가 아닌 인포테크라 보는 것이 옳다" -/
  a1 : ¬ w.ownerDiffers

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Deemed w := by
  have _ := hf.f2
  apply not_deemed_of_same_owner
  · exact ha.a1
  · simp [Lacks, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9916
    asset := .share }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C2017Du31460
