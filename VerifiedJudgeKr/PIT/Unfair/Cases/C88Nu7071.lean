import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 1989-09-26 선고 88누7071 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-09-26_88누7071.md` (sha256 `45aebcf09cb334a6…`).
문장 대장: `docs/pit101/ledger/88누7071.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C88Nu7071

namespace I1

/-!
## 쟁점 88누7071-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s15] 원문: "원심판결에는 채증법칙에 위배하였거나"

**미증명** (court_undetermined): 원심이 채택한 감정이 합리적이지 않다며 파기환송했다. 처분의 적법 여부 결론이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "소득세법 제55조 제1항" -/
  f1 : w.basis = .art55
  /-- [s7] 원문: "원고와 특수관계에 있는 소외 대왕산업주식회사에 임대" -/
  f2 : w.deal = .provide
  /-- [s7] 원문: "합한 금액으로 나누고 이에 이 사건 토지에 대한 시가표준액을 곱하여" -/
  f3 : w.usedMethod = some .buildingApportion

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art55
    deal := .provide
    usedMethod := some .buildingApportion }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C88Nu7071
