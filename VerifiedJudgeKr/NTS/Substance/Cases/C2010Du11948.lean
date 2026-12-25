import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2012-04-26 선고 2010두11948 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-04-26_2010두11948.md` (sha256 `0c3149bf9b9390a6…`).
문장 대장: `docs/nts14/ledger/2010두11948.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2010Du11948

namespace I1

/-!
## 쟁점 2010두11948-1 — 보정용

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s20] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (rule_gap): 실질 귀속자 판단이 다툼이다. 대금 지급·업무 주도 사실에서 "지배·관리 능력 없음"과 "실질 지배"를 끌어내는 일반 법리가 없고, "실질적 주체는 원고들" 판단은 결론 자체다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "약 47억 원에 인수한" -/
  f1 : .holder ∈ w.titled
  /-- [s14] 원문: "모두 원고들이 이 사건 벨기에 법인들의 이름으로 지급하였고" -/
  f2 : .behind ∈ w.funded
  /-- [s14] 원문: "전 과정을 원고들과 그들의 투자자문사가 주도적으로 담당하였다" -/
  f3 : .behind ∈ w.managed

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "이러한 형식과 실질의 괴리는 오로지 조세회피의 목적에서 비롯되었으므로" -/
  a1 : w.avoidanceGap

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    funded := [.behind],
    managed := [.behind],
    avoidanceGap := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2010Du11948
