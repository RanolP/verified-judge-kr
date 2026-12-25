import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2019-09-10 선고 2016두1165 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-09-10_2016두1165.md` (sha256 `366d2770bceee8b2…`).
문장 대장: `docs/gift45/ledger/2016두1165.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2016Du1165

namespace I2

/-!
## 쟁점 2016두1165-2 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s30] 원문: "조세회피의 목적이 부정되지 않는 한 이 사건 조항을 적용하여 증여로 의제하여 과세할 수 있다"

이 판결이 스스로 세운 법리로 증명함: target_legal_registry
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것, 이하 ‘구 상증세법’이라 한다) 제45조의2에 따라" -/
  f1 : w.lawBefore = some 8828
  /-- [s9] 원문: "기명식 전환사채(이하 ‘이 사건 각 전환사채’라 한다)를 발행하여" -/
  f2 : w.asset = .bond
  /-- [s9] 원문: "각 발행총액 15억 원(= 소외 1 8억 7,000만 원 + 원고 6억 3,000만 원)의 기명식 전환사채(이하 ‘이 사건 각 전환사채’라 한다)를 발행하여 2006. 1. 16.과 2006. 2. 1. 각 전환사채발행의 등기를 마쳤고, 그 무렵 이 사건 각 전환사채는 사채원부에 등재되었다." -/
  f3 : w.record = .bondRegister
  /-- [s30] 원문: "소외 2가 원고 앞으로 최초로 명의신탁한 기명식 전환사채이므로" -/
  f4 : w.origin = .initial
  /-- [s17] 원문: "원고가 소외 2에게 이 사건 각 전환사채의 주식전환 등에 관한 포괄적인 권한을 위임한 것으로 보인다는 원심의 사실인정" -/
  f5 : w.consent = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "이 사건 각 전환사채 중 원고 명의로 인수한 것은 소외 2가 원고 앞으로 최초로 명의신탁한 기명식 전환사채이므로" -/
  a1 : w.ownerDiffers

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Deemed w ∧ ¬ Unilateral w := by
  refine ⟨?_, ?_⟩
  · have _ := hf.f4
    refine Or.inl ⟨?_, ?_, ?_, ha.a1⟩
    · simp [Has, hf.f1]
    · simp [Target, hf.f2]
    · simp [Recorded, hf.f3]
  · simp [Unilateral, hf.f5]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8828
    asset := .bond
    record := .bondRegister
    origin := .initial
    ownerDiffers := True
    consent := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2016두1165-3 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s31] 원문: "위 전환사채에 대하여 이 사건 조항을 적용하여 과세할 수 있다면 위 전환사채에 상응하여 원고 명의로 전환된 2,520,000주 중 이 사건 주식에 대해서 이 사건 조항을 다시 적용하여 과세할 수는 없다"

**미증명** (court_undetermined): 법원은 전환사채를 과세할 수 있다면 전환된 주식에 다시 과세할 수 없다고 조건부로만 판단했고(s31), 전환사채를 증여의제로 과세할 수 있는지는 원심이 판단하지 않았다며(s32) 파기환송했다. 최초 명의신탁재산이 과세될 수 있다는 판단(priorDeemable)을 조건 없이 말한 구절이 없어 Repeated w를 끌어낼 수 없다. 조건부 명제만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것, 이하 ‘구 상증세법’이라 한다) 제45조의2에 따라" -/
  f1 : w.lawBefore = some 8828
  /-- [s11] 원문: "주식전환을 청구하여" -/
  f2 : w.asset = .share
  /-- [s11] 원문: "2006. 2. 8. 그에 관한 각 명의개서가 이루어졌다" -/
  f3 : w.record = .shareRegister
  /-- [s11] 원문: "2006. 2. 8. 그에 관한 각 명의개서가 이루어졌다" -/
  f4 : w.regDate = some 20060208
  /-- [s31] 원문: "위 전환사채에 상응하여 원고 명의로 전환된 2,520,000주 중 이 사건 주식" -/
  f5 : w.origin = .bondConversion

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.priorDeemable → Repeated w := by
  intro h
  refine Or.inl ?_
  simp only [hf.f5]
  exact Or.inr h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8828
    asset := .share
    record := .shareRegister
    regDate := some 20060208
    origin := .bondConversion }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.NomineeTrust.Cases.C2016Du1165
