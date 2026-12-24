import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 1991-11-22 선고 91누1691 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-11-22_91누1691.md` (sha256 `21b900476cac53f6…`).
문장 대장: `docs/cit40/ledger/91누1691.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C91Nu1691

namespace I1

/-!
## 쟁점 91누1691-1 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (no_facts): 1985 사업연도의 기간이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "청산금 10억 원을 지급받을 권리는" -/
  f1 : w.item = Item.claim

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.claim }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 91누1691-2 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (no_facts): 1985 사업연도의 개시일·종료일이 판결문에 없다. 이 시기 자산 양도 규칙은 개시일이 있어야 적용된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "대금청산과 소유권이전등기 중 먼저 이행된 날" -/
  f1 : w.item = Item.asset
  /-- [s11] 원문: "그 소유권이전등기일이 같은해 12.26." -/
  f2 : w.registered = some 19851226
  /-- [s9] 원문: "같은 해 12.27. 6억 원을 각 지급받은" -/
  f3 : w.paid = some 19861227

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.asset
    registered := some 19851226
    paid := some 19861227 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Timing.Cases.C91Nu1691
