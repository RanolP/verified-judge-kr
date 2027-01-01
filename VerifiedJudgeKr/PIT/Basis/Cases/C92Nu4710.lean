import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1993-12-21 선고 92누4710 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-12-21_92누4710.md` (sha256 `dc761fe1dfc4f10c…`).
문장 대장: `docs/pit96/ledger/92누4710.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C92Nu4710

namespace I1

/-!
## 쟁점 92누4710-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s10] 원문: "양도가액은 실지거래가액으로, 취득가액은 기준시가의 하나인 환산가액으로 양도차익을 산정하여야 할 것이나"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 토지 및 건물이 1987. 8. 13. 임의경매의 실행으로 법인인 판시 은행에게 경락되었고" -/
  f1 : w.transferDate = some 19870813
  /-- [s9] 원문: "이 사건 토지 및 건물" -/
  f2 : w.asset = .realty
  /-- [s9] 원문: "임의경매의 실행으로 법인인 판시 은행에게 경락되었고" -/
  f3 : w.transferredTo = .corporation
  /-- [s9] 원문: "양도 당시의 실지거래가액은 확인이 된다는 사실" -/
  f4 : ∃ p, w.transferPrice = some p
  /-- [s9] 원문: "위 각 부동산의 취득당시의 실지거래가액은 확인이 되지 아니하나" -/
  f5 : w.acqPrice = none
  /-- [s9] 원문: "양도가액은 양도 당시의 실지취득가액, 취득가액은 의제취득시기인 1975. 1. 1. 당시를 기준으로 한 환산가액으로 양도차익을 산정한 것" -/
  f6 : w.assessed = .mixed
  /-- [m1] 원문: "같은법시행령 (1989.8.1. 대통령령 제12767호로 개정되기 전의 것) 제170조 제1항 본문 및 단서" -/
  f7 : w.decreeBefore = some 12767
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.assessDate = none

theorem holding (w : World) (hf : Findings w) : Lawful w := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f1], by simp [LawLacks, Lacks, hf.f1], Or.inl hf.f2⟩
  have hB : EraB w := ⟨hS, by simp [Dec1996Off, Lacks, hf.f8, hf.f7]⟩
  obtain ⟨p, hp⟩ := hf.f4
  simp only [Lawful, hf.f6]
  exact ⟨hB, .public hB (by simp [DecLacks, Lacks, hf.f1]) (Or.inr ⟨by simp [hf.f3], p, hp⟩), Or.inl ⟨⟨p, hp⟩, hf.f5⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19870813
    transferredTo := .corporation
    transferPrice := some 1
    assessed := .mixed
    decreeBefore := some 12767 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, ⟨1, rfl⟩, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 92누4710-2 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s12] 원문: "이와 같은 원심의 잘못은 판결의 결과에는 영향이 없다 할 것이다"

이 판결이 스스로 세운 법리로 증명함: no_harm
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 토지 및 건물이 1987. 8. 13. 임의경매의 실행으로 법인인 판시 은행에게 경락되었고" -/
  f1 : w.transferDate = some 19870813
  /-- [s9] 원문: "이 사건 토지 및 건물" -/
  f2 : w.asset = .realty
  /-- [s9] 원문: "임의경매의 실행으로 법인인 판시 은행에게 경락되었고" -/
  f3 : w.transferredTo = .corporation
  /-- [s9] 원문: "양도 당시의 실지거래가액은 확인이 된다는 사실" -/
  f4 : ∃ p, w.transferPrice = some p
  /-- [s9] 원문: "위 각 부동산의 취득당시의 실지거래가액은 확인이 되지 아니하나" -/
  f5 : w.acqPrice = none
  /-- [s9] 원문: "양도가액은 양도 당시의 실지취득가액, 취득가액은 의제취득시기인 1975. 1. 1. 당시를 기준으로 한 환산가액으로 양도차익을 산정한 것" -/
  f6 : w.assessed = .mixed
  /-- [m1] 원문: "같은법시행령 (1989.8.1. 대통령령 제12767호로 개정되기 전의 것) 제170조 제1항 본문 및 단서" -/
  f7 : w.decreeBefore = some 12767
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.assessDate = none
  /-- [s12] 원문: "피고가 이 사건 부과처분을 함에 있어 이 사건 토지 및 건물의 환산가액으로 삼은 합계금 173,868,510원" -/
  f9 : w.acqUsedAmount = some 173868510

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "환지토지 환산방식에 의하여 산정하더라도 그 금액에다 이 사건 건물의 환산취득가액을 합하면 피고가 이 사건 부과처분을 함에 있어 이 사건 토지 및 건물의 환산가액으로 삼은 합계금 173,868,510원보다 훨씬 낮으므로" -/
  a1 : ∃ r, w.acqRightAmount = some r ∧ r < 173868510

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lawful w ∧ AcqNotShort w := by
  constructor
  · have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f1], by simp [LawLacks, Lacks, hf.f1], Or.inl hf.f2⟩
    have hB : EraB w := ⟨hS, by simp [Dec1996Off, Lacks, hf.f8, hf.f7]⟩
    obtain ⟨p, hp⟩ := hf.f4
    simp only [Lawful, hf.f6]
    exact ⟨hB, .public hB (by simp [DecLacks, Lacks, hf.f1]) (Or.inr ⟨by simp [hf.f3], p, hp⟩), Or.inl ⟨⟨p, hp⟩, hf.f5⟩⟩
  · obtain ⟨r, hr, hlt⟩ := ha.a1
    exact ⟨_, r, hf.f9, hr, by omega⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19870813
    transferredTo := .corporation
    transferPrice := some 1
    assessed := .mixed
    decreeBefore := some 12767
    acqUsedAmount := some 173868510
    acqRightAmount := some 92924959 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ⟨1, ?_⟩, ?_, ?_, ?_, ?_, ?_⟩, ⟨⟨92924959, ?_, by decide⟩⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Basis.Cases.C92Nu4710
