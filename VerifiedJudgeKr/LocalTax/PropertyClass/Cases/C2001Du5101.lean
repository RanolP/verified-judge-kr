import VerifiedJudgeKr.LocalTax.PropertyClass.Rules

/-!
# 대법원 2001-12-14 선고 2001두5101 (종합토지세의부과처분및압류처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-12-14_2001두5101.md` (sha256 `e6f6181e21ba44da…`).
문장 대장: `docs/ltx106/ledger/2001두5101.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyClass.Cases.C2001Du5101

namespace I4

/-!
## 쟁점 2001두5101-4 — 보정용

법원의 결론: 과세관청이 적용한 구분이 적법하다(파기환송은 그 방향)
[s20] 원문: "법 제234조의15 제2항 제6호 소정의 분리과세대상에 해당하지 아니한다고 한 원심의 판단은 정당"

**미증명** (no_facts): 이 토지가 개인 소유의 위토라는 인정사실 문장이 없다(s19는 시행령의 평가, s20은 결론). 영 제194조의15 ④ 각 호에 해당하지 않는다는 판단은 결론 자체라 전제로 받지 않았다. 빠진 사실: 토지의 소유자(개인)와 용도(위토), 각 호 어느 사업·주체에도 해당하지 않는 사실.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "과세기준일을 1999. 6. 1.로 하는" -/
  f1 : w.taxDate = 19990601

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxDate := 19990601 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.LocalTax.PropertyClass.Cases.C2001Du5101
