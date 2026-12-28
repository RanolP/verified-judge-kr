import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2022-12-15 선고 2022두53716 (중앙노동위원회교섭단위분리결정재심결정취소)

원문: precedent-kr `일반행정/대법원/대법원_2022-12-15_2022두53716.md` (sha256 `a80fcdf046e38c5e…`).
문장 대장: `docs/cba32/ledger/2022두53716.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2022Du53716

namespace I1

/-!
## 쟁점 2022두53716-1 — 검증용(사후 검증)

법원의 결론: 교섭단위를 분리할 필요가 없다
[s15] 원문: "예외적으로 교섭단위를 분리할 필요성이 인정된다고 볼 수도 없으므로, 이와 다른 원심판단을 수긍할 수 없다"

**미증명** (rule_gap): 교섭단위를 분리할 필요가 있는지(제29조의3 제2항)는 근로조건의 차이·고용형태·교섭 관행을 종합한 평가이고 규칙으로 옮겨져 있지 않다(goals가 비어 있다). 어휘로 옮기지 못한 사실: 조합원 구성과 조직대상의 중복, 업무의 동질성, 신규채용 중단(s14), 같은 관리규정·조례의 적용(s19), 별도 교섭 관행이 없음(s20), 호봉제회계직의 비율(s24). 분리를 주장하는 쪽이 증명책임을 진다는 법리(s10)도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "원고 지역 내 교육공무직원은 4개 노동조합에 분산 가입되어 있는데" -/
  f1 : ∃ n, w.unions = some n ∧ 4 ≤ n

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    unions := some 4 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2022Du53716
