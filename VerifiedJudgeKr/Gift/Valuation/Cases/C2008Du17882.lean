import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2011-04-28 선고 2008두17882 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-04-28_2008두17882.md` (sha256 `0bf1cf8ea6ad35bb…`).
문장 대장: `docs/inh60/ledger/2008두17882.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2008Du17882

namespace I2

/-!
## 쟁점 2008두17882-2 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s17] 원문: "원심의 이러한 판단은 정당하고, 거기에 상고이유에서 주장하는 바와 같은 우선매수청구권의 시가산정에 관한 법리오해 등의 위법이 없다"

**미증명** (no_facts): 판결문은 우선매수청구권을 어떻게 평가해야 하는지에 관한 원심의 판단(신주인수권증권 평가규정을 준용, 취득 주식은 평가기준일 전후 각 2월 최종시세 평균)과 대법원의 수긍만 적었다. 과세관청이 실제로 어떤 방법으로 평가했는지(w.method), 그 방법을 법령대로 적용했는지(suppApplied)를 말하는 구절이 없다. 시가를 산정하기 어렵다는 것은 판단 구절뿐이어서 그것만으로 요건 하나(HardToAssess w)를 증명하면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것) 제2조 제1항, 제3항, 제31조 제1항, 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s11] 원문: "무상으로 이전한 것으로 볼 수 있어 증여세의 과세대상에 해당한다" -/
  f2 : w.cause = .gift
  /-- [s16] 원문: "이 사건 우선매수청구권" -/
  f3 : w.asset = .other

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "이 사건 우선매수청구권의 시가를 산정하기 어려울 뿐만 아니라" -/
  a1 : HardToAssess w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.method = .supplementary → w.suppApplied → Lawful w := by
  intro hm hs
  simp only [Lawful, hm]
  exact ⟨Or.inl ha.a1, hs⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    asset := .other }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl⟩, ⟨?_⟩⟩
  intro e he
  cases he

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C2008Du17882
