import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2005-01-27 선고 2003두4300 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-01-27_2003두4300.md` (sha256 `cce03dc9653421be…`).
문장 대장: `docs/gift45/ledger/2003두4300.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2003Du4300

namespace I1

/-!
## 쟁점 2003두4300-1 — 보정용

법원의 결론: 증여의제가 성립한다(과세 적법)
[s11] 원문: "원심의 위와 같은 인정과 판단은 정당하고"

**미증명** (rule_gap): 법원의 결론은 유예기간 실명전환 특례(제43조 제1항 제2호)가 제3자 매도에는 적용되지 않는다는 것인데, 규칙은 Converted를 Excepted에 넣지 않았고 ¬ Converted w는 허용 목표가 아니다. Deemed w도 안 된다: 원심 인정사실이 '판시와 같은 사실'로 생략되어 이 사건 주식이 주주명부에 명의자 이름으로 명의개서되었다는 인정 구절이 없다(s10의 주주명부 언급은 조문 내용이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세및증여세법(1998. 12. 28. 법률 제5582호로 개정되기 전의 것) 제43조 제1항 제2호" -/
  f1 : w.lawBefore = some 5582
  /-- [s10] 원문: "이 사건 주식이 명의신탁자 명의로 전환되지 않고 제3자에게 매도된 이 사건의 경우" -/
  f2 : w.asset = .share
  /-- [s10] 원문: "이 사건 주식이 명의신탁자 명의로 전환되지 않고 제3자에게 매도된 이 사건의 경우" -/
  f3 : w.convertedToTrustor = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "이 사건 주식이 명의신탁자 명의로 전환되지 않고" -/
  a1 : w.ownerDiffers

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Converted w := by
  intro h
  have h3 := h.2.2
  simp [hf.f3] at h3

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5582
    asset := .share
    convertedToTrustor := none
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2003두4300-2 — 보정용

법원의 결론: 증여의제가 성립한다(과세 적법)
[s16] 원문: "원심의 위와 같은 인정과 판단은 위 법리에 따른 것으로서 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 법원은 조세회피 목적이 '없었다고 인정하기에 부족하고 달리 이를 인정할 증거가 없'다는 원심을 수긍했다. 지금 규칙(NoAvoidance)은 증명 부족 판단을 w.avoidance로 받는다. 이 쟁점에는 아직 그 전제를 옮기지 않았다. 옮기면 ¬ NoAvoidance w는 규칙에서 나온다. Deemed w는 나오지 않는다: 원심 인정사실이 생략되어 주주명부 명의개서를 인정한 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1996. 12. 30. 법률 제5193호 상속세및증여세법으로 전문 개정되기 전의 것) 제32조의2 제1항" -/
  f1 : w.lawBefore = some 5193
  /-- [s15] 원문: "이 사건 주식 발행회사인 ○○○ 주식회사" -/
  f2 : w.asset = .share

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "신탁자인 원고보조참가인에게" -/
  a1 : w.ownerDiffers

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Has w 3474 19820101 ∧ Target w ∧ w.ownerDiffers := by
  refine ⟨?_, ?_, ha.a1⟩
  · simp [Has, hf.f1]
  · simp [Target, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5193
    asset := .share
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.NomineeTrust.Cases.C2003Du4300
