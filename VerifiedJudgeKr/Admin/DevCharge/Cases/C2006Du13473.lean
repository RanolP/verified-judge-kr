import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2008-04-24 선고 2006두13473 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2008-04-24_2006두13473.md` (sha256 `4686807d953f2db0…`).
문장 대장: `docs/devcharge5/ledger/2006두13473.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2006Du13473

namespace I1

/-!
## 쟁점 2006두13473-1 — 보정용

법원의 결론: 다른 법률의 부과금 면제가 적용된다
[s8] 원문: "신법인 농협법 제8조의 규정이 개발이익법 제7조 및 개발이익법 시행령 제5조의 규정보다 우선 적용된다고 해석하여야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: agri_coop_new_act, later_law_first
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 개발이익환수에 관한 법률 시행령(1994. 9. 1. 대통령령 제14373호로 개정되기 전의 것) 제5조" -/
  f1 : ∃ l, w.levyReliefLaw = some l ∧ l < 19940901
  /-- [m1] 원문: "구 농업협동조합법(2004. 12. 31. 법률 제7273호로 개정되기 전의 것) 제8조" -/
  f2 : w.coopLaw = some .agri2000

theorem holding (w : World) (hf : Findings w) : CoopLawFirst w := by
  obtain ⟨l, hl, h⟩ := hf.f1
  exact ⟨.agri2000, l, hf.f2, hl, Nat.lt_trans h (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    levyReliefLaw := some 19930812
    coopLaw := some .agri2000 }

theorem consistent : Findings model := by
  exact ⟨⟨19930812, rfl, by decide⟩, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2006Du13473
