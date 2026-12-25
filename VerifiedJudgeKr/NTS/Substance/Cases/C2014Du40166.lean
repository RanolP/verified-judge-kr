import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2015-08-19 선고 2014두40166 (법인세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-08-19_2014두40166.md` (sha256 `45857abb75eb4383…`).
문장 대장: `docs/nts14/ledger/2014두40166.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2014Du40166

namespace I1

/-!
## 쟁점 2014두40166-1 — 검증용(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s13] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (rule_gap): 실질 귀속자 판단이 다툼이다. 인정사실(자금·업무·시설)에서 "지배·관리 능력 없음"과 "실질 지배"를 끌어내는 일반 법리가 없고, 형식상 당사자·실질 주체라는 판단은 결론 자체다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "우선주 49,016,485주를 1주당 15,000원에 양도" -/
  f1 : .holder ∈ w.titled
  /-- [s11] 원문: "2010. 8. 12." -/
  f2 : w.date = some 20100812

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "조세를 회피할 목적에서 비롯된 것으로 볼 수 있다" -/
  a1 : w.avoidanceGap

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    date := some 20100812,
    avoidanceGap := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2014Du40166
