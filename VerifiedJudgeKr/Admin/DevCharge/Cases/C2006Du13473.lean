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

**미증명** (rule_gap): 순환: 다툰 것이 바로 어느 면제 조항이 신법인지다. 원심은 면제 규정이 1961년부터 있었다고 보았고 대법원은 새로 제정된 농협법의 시행일(2000. 7. 1.)을 기준으로 삼았다. 그 날짜를 면제 조항의 시행일로 받으면 다툰 판단을 전제로 받는 것이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 개발이익환수에 관한 법률 시행령(1994. 9. 1. 대통령령 제14373호로 개정되기 전의 것) 제5조" -/
  f1 : ∃ l, w.levyReliefLaw = some l ∧ l < 19940901

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    levyReliefLaw := some 19930812 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2006Du13473
