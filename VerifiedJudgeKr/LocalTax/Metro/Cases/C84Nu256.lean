import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1986-02-25 선고 84누256 (등록세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-02-25_84누256.md` (sha256 `89a08df56fae7ea9…`).
문장 대장: `docs/metro13/ledger/84누256.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C84Nu256

namespace I1

/-!
## 쟁점 84누256-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s33] 원문: "같은 견해에선 원심판단은 정당하고"

**미증명** (no_facts): 판결문(대법원)에 이 사건의 사실관계(설립·취득·등기일, 소재지, 처분의 근거 조항, 승계취득 사실)를 인정한 문장이 하나도 없고 법령 해석만 있다. 또 법원의 이유(제3호의 부동산등기는 제4호의 공장 등기를 제외한 것이고, 공장의 승계취득은 제4호에서 제외된다)는 Rules.lean에 옮겨져 있지 않다(rule_gap이기도 하다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeAsOf = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C84Nu256
