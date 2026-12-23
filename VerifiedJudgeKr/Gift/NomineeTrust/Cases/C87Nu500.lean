import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1987-10-26 선고 87누500 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-10-26_87누500.md` (sha256 `6f441c46f69c80b3…`).
문장 대장: `docs/gift45/ledger/87누500.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C87Nu500

namespace I1

/-!
## 쟁점 87누500-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s11] 원문: "같은법 조항의 증여의제에 해당한다 할 것이므로"

이 판결이 스스로 세운 법리로 증명함: target_legal_registry
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s7] 원문: "소외 임희수가 1983.8.29 자본금 3억원, 발행주식 총수 60,000주, 1주의 금액 금 5,000원으로 하여 설립한 소외 대웅종합건설주식회사(이하 대웅건설이라고 줄여 씀)를 인수하여 원고들과의 합의아래 대웅건설의 주주명부에" -/
  f3 : ∃ d, w.regDate = some d ∧ 19830829 ≤ d
  /-- [s9] 원문: "위 각 주식은 기명주식인 사실이 인정되므로" -/
  f4 : w.asset = .share
  /-- [s7] 원문: "대웅건설의 주주명부에 원고 김종규를 주식 18,000주, 금 90,000,000원 상당, 원고 조분식을 주식 6,000주, 금 30,000,000원 상당, 원고 조화자를 주식 12,000주, 금 60,000,000원상당의 주주로 등재한 사실" -/
  f5 : w.record = .shareRegister
  /-- [s7] 원문: "원고들과의 합의아래" -/
  f6 : w.consent = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s7] 원문: "원고들 명의의 위 각 주식의 실질소유자는 위 박해선이라 할 것이고" -/
  a1 : w.ownerDiffers

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Deemed w := by
  have _ := hf.f6
  obtain ⟨d, hd, hge⟩ := hf.f3
  refine Or.inl ⟨?_, ?_, ?_, ha.a1⟩
  · simp only [Has, hf.f1, hf.f2, hd]
    exact Or.inr (Nat.le_trans (by decide) hge)
  · simp [Target, hf.f4]
  · simp [Recorded, hf.f5]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regDate := some 19830829
    asset := .share
    record := .shareRegister
    consent := some true
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, ⟨19830829, rfl, by decide⟩, rfl, rfl, rfl⟩, ⟨trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C87Nu500
