import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1993-09-28 선고 93누845 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-09-28_93누845.md` (sha256 `3fc8682712280b40…`).
문장 대장: `docs/pit96/ledger/93누845.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C93Nu845

namespace I1

/-!
## 쟁점 93누845-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s11] 원문: "위와 같은 방법으로 계산한 가액을 기초로 양도차익을 산정하여서 한 이 사건 과세처분이 적법하다고 본 원심의 판단도 정당하고"

**미증명** (no_facts): Lawful w(혼합 과세)는 MixedOk w = EraB w ∧ DealKind w ∧ OneSideFound w다. 판결문은 원심의 사실인정이 정당하다고만 하고 취득일·양도일을 적지 않아 '취득 후 1년 이내 양도'(WithinYear w)를 세울 수 없고, 이 사건 거래가 국세청장 지정 거래에 해당한다고 직접 말하는 구절도 없다(일반 법리와 '같은 취지의 원심판단은 정당'뿐이다). 어느 쪽 실지거래가액이 확인되는지를 말하는 금액 구절도 없다. 또 일괄 양도한 여러 자산의 실지거래가액을 기준시가 비율로 안분하는 규칙(구 시행령 제170조 제2항)은 규칙에 없다. 시기(EraB w, 제12767호 개정 전)만 시행령·법률 표기로 부분 증명했다(양도일이 없어 표기에 기댄 증명이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1990.12.31. 법률 제4281호로 개정되기 전의 것) 제23조 제4항 단서" -/
  f1 : w.lawBefore = some 4281
  /-- [m1] 원문: "같은법시행령(1989.8.1. 대통령령 제12767호로 개정되기 전의 것) 제170조 제1항, 제2항" -/
  f2 : w.decreeBefore = some 12767
  /-- [s11] 원문: "이 사건 건물에 대한 양도차익" -/
  f3 : w.asset = .realty
  /-- [s11] 원문: "안분된 다른 한쪽의 실지거래가액을 기준으로 영 제170조 제1항 단서에 의하여 환산할 수 있는 것이므로 위와 같은 방법으로 계산한 가액을 기초로 양도차익을 산정하여서 한 이 사건 과세처분" -/
  f4 : w.assessed = .mixed
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.transferDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.assessDate = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : EraB w ∧ DecLacks w 12767 19890801 := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f5, hf.f1], by simp [LawLacks, Lacks, hf.f5, hf.f1], Or.inl hf.f3⟩
  exact ⟨⟨hS, by simp [Dec1996Off, Lacks, hf.f6, hf.f2]⟩, by simp [DecLacks, Lacks, hf.f5, hf.f2]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4281
    decreeBefore := some 12767
    assessed := .mixed }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C93Nu845
