import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1996-06-11 선고 96누3371 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-06-11_96누3371.md` (sha256 `a381b3e2337fcca1…`).
문장 대장: `docs/vat6/ledger/96누3371.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C96Nu3371

namespace I2

/-!
## 쟁점 96누3371-2 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s10] 원문: "이 부분은 원고가 실질적으로 얻은 이익이 있는가의 유무에 불구하고 부가가치세법상의 재화의 공급에 해당하는 것"

**미증명** (no_facts): 자재 공급이 원고의 어떤 과세사업에서 이루어졌는지(사업의 종류, 자재가 그 사업의 재화인지)에 대한 인정이 없다. 실질 이익이 없어도 인도·양도라는 부분은 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "자재 등을 직접 구입하여" -/
  f1 : w.object = some .movable
  /-- [s10] 원문: "소외 2로부터 그 비용을 지급 받는" -/
  f2 : w.cause = some .sale
  /-- [s10] 원문: "원고가 이 사건 공사에 대한 자재 등을 직접 구입하여" -/
  f3 : w.actor = some .supplier

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Goods w ∧ Transferred w := by
  exact ⟨by simp [Goods, hf.f1], hf.f3, _, hf.f2, trivial⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .movable
    cause := some .sale
    actor := some .supplier }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Supply.Cases.C96Nu3371
