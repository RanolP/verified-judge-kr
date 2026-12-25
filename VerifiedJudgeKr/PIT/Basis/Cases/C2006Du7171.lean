import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 2007-04-26 선고 2006두7171 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-04-26_2006두7171.md` (sha256 `5663a0d6240e1acf…`).
문장 대장: `docs/pit96/ledger/2006두7171.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C2006Du7171

namespace I1

/-!
## 쟁점 2006두7171-1 — 보정용

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s10] 원문: "구 소득세법 제114조 제5항에 따라 결국 기준시가에 의할 수밖에 없으므로"

**미증명** (rule_gap): 법원은 지정지역 부동산이라 실지거래가액 사유에 해당하지만 실지거래가액을 인정·확인할 수 없어 구 소득세법 제114조 제5항에 따라 기준시가에 의한다고 했다. 규칙에는 2000~2006년 양도분의 추계(제114조 제5항)도, 부담부증여의 채무액 비율 안분(시행령 제159조)도 없다. 과세관청이 실제로 쓴 기준(assessed)을 말하는 구절도 없다("이와 같은 취지의 원심판단"이라고만 한다). 지정지역 사유 해당과 실지양도가액 미확인만 부분 증명했다(양도일이 없어 시기는 "제7006호로 개정되기 전의 것" 표기로 골랐다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "투기지역 안의 부동산으로" -/
  f1 : w.inDesignatedArea = true
  /-- [s10] 원문: "이 사건 부동산의 부담부증여" -/
  f2 : w.asset = .realty
  /-- [m1] 원문: "구 소득세법(2003. 12. 30. 법률 제7006호로 개정되기 전의 것)" -/
  f4 : w.lawBefore = some 7006
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.transferDate = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "당해 자산의 가액은 그 양도 당시의 실지거래가액을 인정 또는 확인할 수 없는 경우에 해당하여" -/
  a1 : w.transferPrice = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : DealKind w ∧ Unclear w := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f5, hf.f4], by simp [LawLacks, Lacks, hf.f5, hf.f4], Or.inl hf.f2⟩
  have hD : EraD w := ⟨hS, by simp [LawHas, Has, hf.f5, hf.f4]⟩
  exact ⟨.designatedArea hD (by simp [LawHas, Has, hf.f5, hf.f4]) hf.f1, Or.inl ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    inDesignatedArea := true
    lawBefore := some 7006 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C2006Du7171
