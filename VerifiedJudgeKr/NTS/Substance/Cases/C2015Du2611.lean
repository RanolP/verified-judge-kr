import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2016-12-15 선고 2015두2611 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-12-15_2015두2611.md` (sha256 `b929a3dbc191da6d…`).
문장 대장: `docs/nts14/ledger/2015두2611.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2015Du2611

namespace I1

/-!
## 쟁점 2015두2611-1 — 검증용(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s40] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (rule_gap): 실질 귀속자 판단이 다툼이다. 인정사실(자금·업무·시설)에서 "지배·관리 능력 없음"과 "실질 지배"를 끌어내는 일반 법리가 없고, 형식상 당사자·실질 주체라는 판단은 결론 자체다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "원고 유에스 엘피가 소외 4의 요청에 따라" -/
  f1 : .behind ∈ w.funded
  /-- [s33] 원문: "이 사건 주식의 처분과 관련한 의사결정과 이후 협상 등은 주로 론스타펀드와 그 자회사 임원들이 수행하였다" -/
  f2 : .behind ∈ w.managed
  /-- [s31] 원문: "이 사건 주식’이라 한다)를 싱가폴 법인에게" -/
  f3 : .holder ∈ w.titled
  /-- [s31] 원문: "2004. 12. 17." -/
  f4 : w.date = some 20041217

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s38] 원문: "오로지 한·벨 조세조약을 적용받아 국내에서 양도소득세를 회피하기 위한 목적에서 비롯된" -/
  a1 : w.avoidanceGap

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    funded := [.behind],
    managed := [.behind],
    titled := [.holder],
    date := some 20041217,
    avoidanceGap := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2015Du2611
