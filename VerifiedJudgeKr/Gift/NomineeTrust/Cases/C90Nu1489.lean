import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1990-11-13 선고 90누1489 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-11-13_90누1489.md` (sha256 `901d10fe06ebbd36…`).
문장 대장: `docs/gift45/ledger/90누1489.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C90Nu1489

namespace I1

/-!
## 쟁점 90누1489-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s8] 원문: "증여를 은폐하여 증여세를 회피할 목적으로 한 것이라고 할 수 없을 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s8] 원문: "소외 서울석유주식회사는 1982.2.9. 주유소부지로 사용하기 위하여 이 사건 토지를 매입하였는바, 위 토지의 매도인측에서 양도소득세 관계로 법인인 소외회사 명의로 소유권이전등기를 하여 줄 수 없다고 완강히 주장하고 있었을 뿐 아니라 농지인 위 토지에 관하여는 법률상 소외회사 명의로 소유권이전등기를 경유할 수 없는 것으로 잘못 알고 원고 등에게 명의신탁하여 원고 앞으로 지분소유권이전등기를 경료하는 한편" -/
  f3 : ∃ d, w.regDate = some d ∧ 19820209 ≤ d
  /-- [s7] 원문: "1982.2.9.경 원판시 이 사건 토지를 소외 회사의 자금으로 매입한 뒤 그시경 소외회사의 소액주주였던 원고 및 소외 1 공동명의로 소유권이전등기를 마친 사실" -/
  f4 : ∃ d, w.regDate = some d ∧ d ≤ 19821231
  /-- [s8] 원문: "이 사건 토지를 매입하였는바" -/
  f5 : w.asset = .land
  /-- [s8] 원문: "원고 앞으로 지분소유권이전등기를 경료하는 한편" -/
  f6 : w.record = .landRegistry

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "증여를 은폐하여 증여세를 회피할 목적으로 한 것이라고 할 수 없을 것이다" -/
  a1 : ¬ w.giftTaxAvoidance
  /-- [s8] 원문: "소외회사가 이사건 토지를 매수하여 원고에게 명의신탁하여 소유권이전등기를 한 것" -/
  a2 : w.ownerDiffers

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excepted w := by
  have _ := hf.f5
  have _ := hf.f6
  have _ := ha.a2
  obtain ⟨d, hd, hge⟩ := hf.f3
  obtain ⟨d', hd', hle⟩ := hf.f4
  rw [hd] at hd'
  cases hd'
  refine Or.inl (Or.inr ⟨?_, ?_, Or.inl ha.a1⟩)
  · simp only [Has, hf.f1, hf.f2, hd]
    exact Or.inr (Nat.le_trans (by decide) hge)
  · simp only [Lacks, hf.f1, hd]
    exact Nat.lt_of_le_of_lt hle (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regDate := some 19820209
    asset := .land
    record := .landRegistry
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, ⟨19820209, rfl, by decide⟩, ⟨19820209, rfl, by decide⟩, rfl, rfl⟩, ⟨fun h => h, trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C90Nu1489
