import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2012-04-26 선고 2010두11948 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-04-26_2010두11948.md` (sha256 `0c3149bf9b9390a6…`).
문장 대장: `docs/cit93/ledger/2010두11948.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2010Du11948

namespace I1

/-!
## 쟁점 2010두11948-1 — 보정용

법원의 결론: 과세(원천징수 포함)가 적법하다
[s20] 원문: "원심의 이러한 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: substance
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "한·벨 조세조약 제13조 제3항에 의하여 주식양도로 인한 소득은 양도인의 거주지국에서만 과세되도록 규정되어 있다는 이유로 이 사건 벨기에 법인들" -/
  f1 : w.claimed = some .belgium
  /-- [s17] 원문: "영국 법인인 원고들이 그 실질적인 귀속자이며 그들에게는 한·벨 조세조약 제13조 제3항이 적용될 수 없다는 이유로 이 사건 양도소득에 대한 법인세로 원고 1에 대하여 7,638,984,440원을, 원고 2에 대하여 2,672,391,460원을 각 부과하는 이 사건 처분을 하였다" -/
  f3 : w.taxedAs = .owner

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (4개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "이 사건 벨기에 법인들은 이 사건 주식의 인수와 양도에 관하여 형식상 거래당사자의 역할만을 수행하였을 뿐" -/
  a1 : w.nominalLacksControl
  /-- [s19] 원문: "그 실질적 주체는 원고들" -/
  a2 : w.otherControls
  /-- [s19] 원문: "이러한 형식과 실질의 괴리는 오로지 조세회피의 목적에서 비롯되었으므로" -/
  a3 : w.avoidancePurpose
  /-- [s11] 원문: "영국의 유한 파트너십(limited partnership)인 원고들" -/
  a4 : w.ownerState = some .uk

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Shielded w ∧ ProperTaxpayer w := by
  refine ⟨not_shielded_of_states (s := .belgium) hf.f1 (Or.inr ⟨⟨ha.a1, ha.a2, ha.a3⟩, by simp [hf.f3]⟩) (Or.inl ?_), ?_⟩
  · simp [ha.a4]
  · simp only [ProperTaxpayer, hf.f3]
    exact ⟨ha.a1, ha.a2, ha.a3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimed := some .belgium
    ownerState := some .uk
    taxedAs := .owner
    nominalLacksControl := True
    otherControls := True
    avoidancePurpose := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2010Du11948
