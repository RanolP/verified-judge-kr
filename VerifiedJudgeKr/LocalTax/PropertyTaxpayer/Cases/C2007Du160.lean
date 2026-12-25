import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Rules

/-!
# 대법원 2008-11-13 선고 2007두160 (재산세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-11-13_2007두160.md` (sha256 `2c843d09e2b769bc…`).
문장 대장: `docs/prop107/ledger/2007두160.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyTaxpayer.Cases.C2007Du160

namespace I3

/-!
## 쟁점 2007두160-3 — 보정용

법원의 결론: 지목된 사람이 납세의무자다(파기환송은 그 방향)
[s26] 원문: "구 지방세법 제182조 제1항 본문에 따른 이 사건 재산세등부과처분이 위법하다는 주장은 이유 없다"

**미증명** (no_facts): 원고가 과세대장에 소유자로 등재되어 있다는 사실과 과세기준일이 판결문에 없다. 다툼은 제182조 제1항 본문의 위헌 여부였다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m7] 원문: "제182조 제1항" -/
  f1 : w.taxDate < 20050101

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.LocalTax.PropertyTaxpayer.Cases.C2007Du160
