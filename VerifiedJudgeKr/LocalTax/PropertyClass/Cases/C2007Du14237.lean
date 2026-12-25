import VerifiedJudgeKr.LocalTax.PropertyClass.Rules

/-!
# 대법원 2008-02-29 선고 2007두14237 (종합토지세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-02-29_2007두14237.md` (sha256 `4be0b876402b20d5…`).
문장 대장: `docs/ltx106/ledger/2007두14237.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyClass.Cases.C2007Du14237

namespace I1

/-!
## 쟁점 2007두14237-1 — 보정용

법원의 결론: 과세관청이 적용한 구분이 위법하다(파기환송은 그 방향)
[s15] 원문: "종합합산과세대상으로서의 주거용 건축물에 해당하지 아니한다고 판단하였는바"

**미증명** (rule_conflict): 구 영 제194조의14 ① 2호의 문언(건축 중 포함, 주거용 제외)을 그대로 적용하면 별도합산이 아니다. 법원은 사업계획승인 제외 주상복합의 건축 중 주거부분은 주거용 건축물이 아니라고 했으나, 이는 이 사건 결론 자체라 규칙으로 옮기지 않았다. s13의 "공급 규제 대상이 아니다"만으로는 요건이 정해지지 않는다. 과세기준일도 판결에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 주상복합건물의 주거부분" -/
  f1 : w.residential = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    residential := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyClass.Cases.C2007Du14237
