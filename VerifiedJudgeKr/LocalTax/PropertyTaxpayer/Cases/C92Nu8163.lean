import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Rules

/-!
# 대법원 1993-04-27 선고 92누8163 (종합토지세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-04-27_92누8163.md` (sha256 `300abc515d13dcbb…`).
문장 대장: `docs/prop107/ledger/92누8163.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyTaxpayer.Cases.C92Nu8163

namespace I1

/-!
## 쟁점 92누8163-1 — hold-out(사후 검증)

법원의 결론: 지목된 사람이 납세의무자다(파기환송은 그 방향)
[s18] 원문: "원고 조합은 신탁재산인 이 사건 토지에 대한 사실상의 소유자로서"

**미증명** (no_facts): 과세기준일(부과연도)이 판결 이유 문장에 없다. 수탁자 갈래는 1994년 전 또는 신탁등기 없음을 요구한다. 원심 선고일(1992. 4. 23.)로 보아 1994년 전임은 분명하지만, 절차 문장을 인정사실로 바꾸지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고 조합을 수탁자로 하여 1989.7.31. 원고 조합 명의로 소유권이전등기를 경료" -/
  f1 : w.holding = some .trustee
  /-- [s8] 원문: "원고 조합 명의로 소유권이전등기를 경료" -/
  f2 : w.titleRegistered = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.taxDate < 19940101 → ActualOwner w := by
  intro h
  exact ActualOwner.trustee hf.f1 (Or.inr h) (Or.inl hf.f2)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    holding := some .trustee
    titleRegistered := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyTaxpayer.Cases.C92Nu8163
