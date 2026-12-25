import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2022-03-31 선고 2017두31347 (법인세징수처분등취소청구)

원문: precedent-kr `세무/대법원/대법원_2022-03-31_2017두31347.md` (sha256 `4493cca2ec5322a0…`).
문장 대장: `docs/cit93/ledger/2017두31347.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2017Du31347

namespace I1

/-!
## 쟁점 2017두31347-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하다
[s23] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (rule_gap): 법원의 판단 하나가 곧 결론이라 전제로 받으면 순환이 된다. 다툼은 감자대가·배당의 실질귀속자가 DCC인지 하나이고, 판결은 지배·관리 능력이나 조세회피 목적 같은 요건별 판단을 적지 않고 "실질귀속자는 DCC"라고만 수긍했다. 귀속 요건 셋을 전제로 만들어 넣지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "한네조세협약" -/
  f1 : w.claimed = some .netherlands

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "미합중국 법률에 따라 설립된 외국법인으로서" -/
  a1 : w.ownerState = some .us

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimed := some .netherlands
    ownerState := some .us }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2017Du31347
