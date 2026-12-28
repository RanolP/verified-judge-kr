import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2018-09-13 선고 2015두39361 (교섭단위분리결정재심결정취소)

원문: precedent-kr `일반행정/대법원/대법원_2018-09-13_2015두39361.md` (sha256 `e199b8844f42c749…`).
문장 대장: `docs/cba32/ledger/2015두39361.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2015Du39361

namespace I1

/-!
## 쟁점 2015두39361-1 — 검증용(사후 검증)

법원의 결론: 교섭단위를 분리할 필요가 있다
[s21] 원문: "상용직 근로자들에 대하여는 노동조합법 제29조의3 제2항에서 규정하고 있는 교섭단위를 분리할 필요성이 인정된다"

**미증명** (rule_gap): 교섭단위를 분리할 필요가 있는지(제29조의3 제2항)는 근로조건의 차이·고용형태·교섭 관행을 종합한 평가이고 규칙으로 옮겨져 있지 않다(goals가 비어 있다). 어휘로 옮기지 못한 사실: 상용직 관리규정의 별도 적용과 다른 임금체계(s13, s14), 정원 외·업무 구분·인사교류 불허(s15), 별도 임금협약 관행(s16), 2013년 단체협약이 상용직에 적용되지 않음(s17).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "이 사건 노동조합에는 원고의 상용직 근로자만 가입되어 있고, 고양도시관리공사 노동조합에는 그 외 직종 근로자만이 가입되어 있는 등" -/
  f1 : ∃ n, w.unions = some n ∧ 2 ≤ n

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    unions := some 2 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2015Du39361
