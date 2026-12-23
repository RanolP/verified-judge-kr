import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2009-04-09 선고 2007두26629 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-04-09_2007두26629.md` (sha256 `1933d994e4906c02…`).
문장 대장: `docs/metro13/ledger/2007두26629.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C2007Du26629

namespace I1

/-!
## 쟁점 2007두26629-1 — 보정용

법원의 결론: 중과하지 않는다
[s15] 원문: "그 행위가 위 조항의 ‘법인의 설립’에 해당한다고 보아 등록세를 중과하는 것은 조세 법규를 합리적 이유 없이 확장 또는 유추해석하는 것으로서 허용될 수 없다"

이 판결이 스스로 세운 법리로 증명함: establishment_registration
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2001. 12. 29. 법률 제6549호로 개정되기 전의 것) 제138조 제1항 제1호, 제3호" -/
  f1 : w.lawBefore = some 6549
  /-- [s16] 원문: "이 사건 증자등기 및 부동산등기를 등록세 등 중과대상으로 판단한 원심판결" -/
  f2 : w.basis = .metroCorp
  /-- [s16] 원문: "이 사건 증자등기 및 부동산등기를 등록세 등 중과대상으로 판단한 원심판결" -/
  f3 : w.tax = .registration
  /-- [s9] 원문: "2001. 6. 15. 기존 주주의 주식 전부가 소외 회사에게 양도되면서 상호와 임원진 전부가 교체되고" -/
  f4 : w.eventKind = .takeover
  /-- [s9] 원문: "2001. 6. 15. 기존 주주의 주식 전부가 소외 회사에게 양도되면서 상호와 임원진 전부가 교체되고" -/
  f5 : w.eventDate = some 20010615

theorem holding (w : World) (hf : Findings w) : ¬ Heavy w := by
  apply not_heavy_of_not_trigger w hf.f2
  simp only [TriggerMet, hf.f4]
  intro ⟨hd, _⟩
  rcases hd with ⟨_, ht⟩ | ⟨hl, _⟩
  · rw [hf.f3] at ht
    cases ht
  · simp [lawHas, hf.f1] at hl

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6549
    eventKind := .takeover
    eventDate := some 20010615 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C2007Du26629
