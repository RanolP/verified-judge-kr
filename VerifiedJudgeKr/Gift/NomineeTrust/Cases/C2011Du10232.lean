import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2017-02-21 선고 2011두10232 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-02-21_2011두10232.md` (sha256 `685088c974e9da9a…`).
문장 대장: `docs/gift45/ledger/2011두10232.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2011Du10232

namespace I1

/-!
## 쟁점 2011두10232-1 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s16] 원문: "원심판결의 위 부분 판단에 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어난 잘못이 없다"

**미증명** (rule_gap): 이 쟁점의 결론은 '부(父)가 일방적으로 한 것이라는 주장을 받아들이지 않은 원심 판단에 잘못이 없다'는 것이다. 규칙에는 일방적 등기(Unilateral)가 배제 사유로만 있고 '일방적이지 않다'를 말하는 허용 목표가 없다. 또 원심이 합의 또는 의사소통을 인정했다는 구절은 상고이유를 소개한 문장(s14)에만 있어 w.consent = some true를 인정사실로 옮길 수 없다. 본문 요건(Deemed w)은 쟁점 3에서 따로 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것) 제45조의2 제1항" -/
  f1 : w.lawBefore = some 8828
  /-- [s30] 원문: "이 사건 각 주식에 관하여 2005. 12. 31., 2006. 3. 31., 2006. 12. 31. 및 2007. 3. 31.에 원고 명의로 명의개서가 된 사실" -/
  f2 : w.asset = .share
  /-- [s30] 원문: "원고 명의로 명의개서가 된 사실" -/
  f3 : w.record = .shareRegister

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Has w 3474 19820101 ∧ Target w ∧ Recorded w := by
  refine ⟨?_, ?_, ?_⟩
  · simp [Has, hf.f1]
  · simp [Target, hf.f2]
  · simp [Recorded, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8828
    asset := .share
    record := .shareRegister }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011두10232-2 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s24] 원문: "원심의 위와 같은 판단은 정당하다"

**미증명** (no_facts): 원심 판단은 '조세회피목적이 없었다고 볼 수 없다'(s23)이고 그 이유는 '그 판시와 같은 이유'로만 적혀 있다. 조세회피 목적이 있었다고 적극적으로 판단한 구절이 없어 w.avoidance를 전제로 받을 수 없다(추정·증명책임은 규칙으로 옮겨져 있지 않다). (2026-12-25: 증명 부족 판단을 추정·증명책임에 따라 w.avoidance로 받기로 규칙 설명을 바꿨다. 이 쟁점은 그 방식으로 다시 옮길 후보이며 아직 옮기지 않았다.)
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것) 제45조의2 제1항" -/
  f1 : w.lawBefore = some 8828
  /-- [s30] 원문: "이 사건 각 주식에 관하여 2005. 12. 31., 2006. 3. 31., 2006. 12. 31. 및 2007. 3. 31.에 원고 명의로 명의개서가 된 사실" -/
  f2 : w.asset = .share
  /-- [s30] 원문: "원고 명의로 명의개서가 된 사실" -/
  f3 : w.record = .shareRegister

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Has w 4283 19910101 ∧ Target w ∧ Recorded w := by
  refine ⟨?_, ?_, ?_⟩
  · simp [Has, hf.f1]
  · simp [Target, hf.f2]
  · simp [Recorded, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8828
    asset := .share
    record := .shareRegister }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2011두10232-3 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s31] 원문: "피고가 이 사건 법률조항을 적용하여 증여로 의제하여 과세할 수 있으나"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것) 제45조의2 제1항" -/
  f1 : w.lawBefore = some 8828
  /-- [s30] 원문: "이 사건 각 주식에 관하여 2005. 12. 31., 2006. 3. 31., 2006. 12. 31. 및 2007. 3. 31.에 원고 명의로 명의개서가 된 사실" -/
  f2 : w.asset = .share
  /-- [s30] 원문: "원고 명의로 명의개서가 된 사실" -/
  f3 : w.record = .shareRegister
  /-- [s31] 원문: "이 사건 각 주식 중 2005. 12. 31. 명의개서가 된 부분" -/
  f4 : w.regDate = some 20051231
  /-- [s30] 원문: "원고의 부 소외인은 원고의 대리인으로서 원고 명의로" -/
  f5 : w.consent = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s31] 원문: "소외인이 원고 앞으로 명의개서한 최초의 명의신탁 주식이므로" -/
  a1 : w.ownerDiffers
  /-- [s23] 원문: "이 사건 각 주식의 명의신탁에 조세회피목적이 없었다고 볼 수 없다" -/
  a2 : w.avoidance

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Deemed w ∧ ¬ Unilateral w ∧ ¬ NoAvoidance w := by
  refine ⟨?_, ?_, ?_⟩
  · have _ := hf.f4
    refine Or.inl ⟨?_, ?_, ?_, ha.a1⟩
    · simp [Has, hf.f1]
    · simp [Target, hf.f2]
    · simp [Recorded, hf.f3]
  · simp [Unilateral, hf.f5]
  · intro h; rcases h with h | h
    · exact h.2 ha.a2
    · simp [Lacks, hf.f1] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8828
    asset := .share
    record := .shareRegister
    regDate := some 20051231
    ownerDiffers := True
    avoidance := True
    consent := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2011두10232-4 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s33] 원문: "이 사건 법률조항에 따른 증여의제의 범위 등에 관한 법리를 오해하여 필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 법원은 이 사건 2차 주식이 최초 명의신탁 주식의 매도대금으로 재취득된 주식에 '해당할 여지가 있어' 다시 과세할 수 없게 '될 수 있다'고만 하고, 원심이 그 점을 심리하지 않았다는 이유로 파기환송했다. 2차 주식의 유래(origin)와 증여의제 여부는 정해지지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것) 제45조의2 제1항" -/
  f1 : w.lawBefore = some 8828
  /-- [s30] 원문: "이 사건 각 주식에 관하여 2005. 12. 31., 2006. 3. 31., 2006. 12. 31. 및 2007. 3. 31.에 원고 명의로 명의개서가 된 사실" -/
  f2 : w.asset = .share
  /-- [s30] 원문: "원고 명의로 명의개서가 된 사실" -/
  f3 : w.record = .shareRegister
  /-- [s30] 원문: "2005. 12. 31., 2006. 3. 31., 2006. 12. 31. 및 2007. 3. 31.에 원고 명의로 명의개서가 된 사실" -/
  f4 : w.regDate = some 20060331 ∨ w.regDate = some 20061231 ∨ w.regDate = some 20070331

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Has w 3474 19820101 ∧ Target w ∧ Recorded w := by
  have _ := hf.f4
  refine ⟨?_, ?_, ?_⟩
  · simp [Has, hf.f1]
  · simp [Target, hf.f2]
  · simp [Recorded, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8828
    asset := .share
    record := .shareRegister
    regDate := some 20060331 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Gift.NomineeTrust.Cases.C2011Du10232
