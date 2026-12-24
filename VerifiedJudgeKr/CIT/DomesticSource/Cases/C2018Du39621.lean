import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2022-07-28 선고 2018두39621 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-07-28_2018두39621.md` (sha256 `15fa96a32dafd86d…`).
문장 대장: `docs/cit93/ledger/2018두39621.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2018Du39621

namespace I1

/-!
## 쟁점 2018두39621-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하다
[s25] 원문: "발급사분담금 전액이 사용료소득이라고 본 부분은 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "상표권 사용의 대가에 해당한다고 보고" -/
  f1 : w.asserted = .royalty
  /-- [s16] 원문: "상표권 사용의 대가에 해당한다고 보고" -/
  f2 : w.object = .right
  /-- [s31] 원문: "국내에서 참가인의 상표권을 사용한다" -/
  f3 : w.usedInKR = true

theorem holding (w : World) (hf : Findings w) : Source .territorial w := by
  simp only [Source, hf.f1, RoyaltySource, RoyaltyObject, hf.f2]
  exact ⟨trivial, Or.inl ⟨hf.f3, Or.inl (by simp [hf.f2])⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .royalty
    object := .right
    usedInKR := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2018두39621-2 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s40] 원문: "원심의 판단에는 이 사건 분담금의 법적 성격과 사용료소득의 범위"

**미증명** (other): 법원의 판단 하나가 곧 결론이라 전제로 받으면 순환이 된다. 발급사일일분담금이 상표 사용 대가인지 국외 결제망 역무 대가인지가 다툼이고, 그 소득구분 판단이 곧 결론이다. 규칙에는 대가의 구분을 원자 사실에서 정하는 법리가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "상표권 사용의 대가에 해당한다고 보고" -/
  f1 : w.asserted = .royalty
  /-- [s30] 원문: "국외 거래금액을 기준으로 산정되고" -/
  f2 : w.object = .service

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .royalty
    object := .service }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.DomesticSource.Cases.C2018Du39621
