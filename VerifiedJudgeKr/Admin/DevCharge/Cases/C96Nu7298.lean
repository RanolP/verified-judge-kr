import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1997-02-14 선고 96누7298 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1997-02-14_96누7298.md` (sha256 `ffbe71dffdeff609…`).
문장 대장: `docs/devcharge5/ledger/96누7298.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C96Nu7298

namespace I1

/-!
## 쟁점 96누7298-1 — 보정용

법원의 결론: 다른 법률의 부과금 면제가 적용되지 않는다
[s34] 원문: "수산업협동조합법 제9조가 적용될 수 없는 것이다"

**미증명** (no_facts): 수산업협동조합법 제9조의 (개정) 시행일을 말하는 구절이 없다. 법원은 신법우선의 원칙에 따라 개발이익환수법 제7조와 시행령 제5조가 우선한다고만 했다(s26-s29). 두 조항의 앞뒤를 그 구절에서 전제로 받으면 다툰 결론을 되풀이하게 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "동법시행령(1993. 8. 12. 대통령령 제13956호로 개정된 것" -/
  f1 : ∃ l, w.levyReliefLaw = some l ∧ 19930812 ≤ l

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    levyReliefLaw := some 19930812 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C96Nu7298
