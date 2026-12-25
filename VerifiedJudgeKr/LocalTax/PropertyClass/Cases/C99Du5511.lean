import VerifiedJudgeKr.LocalTax.PropertyClass.Rules

/-!
# 대법원 2000-12-12 선고 99두5511 (종합토지세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-12-12_99두5511.md` (sha256 `5f1cca4f9797150d…`).
문장 대장: `docs/ltx106/ledger/99두5511.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyClass.Cases.C99Du5511

namespace I2

/-!
## 쟁점 99두5511-2 — 보정용

법원의 결론: 과세관청이 적용한 구분이 적법하다(파기환송은 그 방향)
[s14] 원문: "원심의 위와 같은 사실인정 및 판단은 정당"

**미증명** (no_facts): 착공하지 않았다는 사실 문장이 없다. s13은 모델하우스·건축폐자재·"공사의 진척사실은 없었다"는 현황과 "건축중인 토지로 볼 수 없다"는 판단뿐이고, 뒤의 판단은 결론 자체다. 현황에서 착공 여부를 끌어내는 법리는 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 과세기준일인 1996. 6. 1." -/
  f1 : w.taxDate = 19960601

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxDate := 19960601 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.PropertyClass.Cases.C99Du5511
