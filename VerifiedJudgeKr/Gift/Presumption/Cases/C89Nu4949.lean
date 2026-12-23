import VerifiedJudgeKr.Gift.Presumption.Rules

/-!
# 대법원 1990-03-27 선고 89누4949 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-03-27_89누4949.md` (sha256 `ca918b878a17d893…`).
문장 대장: `docs/gift44/ledger/89누4949.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Presumption.Cases.C89Nu4949

namespace I1

/-!
## 쟁점 89누4949-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "상당한 반대급여를 지급하고 양도된 사실이 명백히 인정된 경우에 해당되는 것인가를 심구 확정하여 그에 따라 위에서 본 상속세법 제34조 제1항의 적용여부를 결정하였어야 할 것이니"

**미증명** (court_undetermined): 대법원은 '본다'가 대가 지급의 반증을 배제하지 않는다는 법리만 밝히고, 원심이 확정한 유상양도가 상당한 반대급여를 지급하고 양도된 사실이 명백히 인정된 경우(fairConsideration)에 해당하는지를 심리하라고 파기환송했다. 제34조 제1항의 적용 여부에 관한 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제34조 제1항" -/
  f1 : w.statute = .inheritanceTaxAct
  /-- [s9] 원문: "소외 1에 의한 원고에게의 이 사건 부동산에 관한 설시 양도" -/
  f2 : w.conveyed = true
  /-- [s9] 원문: "소외 1에 의한 원고에게의 이 사건 부동산에 관한 설시 양도가 부자간의 유상양도라는 사실을 확정" -/
  f3 : w.transferee = .linealDescendant ∨ w.transferee = .linealAscendant

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Direct w := by
  refine ⟨hf.f2, ?_⟩
  rcases hf.f3 with h | h <;> simp [h, SpouseOrLineal]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    statute := .inheritanceTaxAct
    conveyed := true
    transferee := .linealDescendant }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Presumption.Cases.C89Nu4949
