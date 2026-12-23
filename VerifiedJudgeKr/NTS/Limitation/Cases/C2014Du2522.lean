import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2015-09-15 선고 2014두2522 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-09-15_2014두2522.md` (sha256 `4c573e43016d0dd6…`).
문장 대장: `docs/nts26/ledger/2014두2522.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2014Du2522

namespace I1

/-!
## 쟁점 2014두2522-1 — 검증용(사후 검증)

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s12] 원문: "이러한 원심의 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (no_facts): 날짜가 하나도 없다. 과세기간별 신고기한·기산일, 부과처분일을 말하는 구절이 없고, 어느 과세기간의 처분인지도 2001년부터 2008년까지 대부업을 했다는 것 말고는 없다. 부정행위로 소득세를 포탈했다는(evaded) 판단 구절도 없다(부정행위 해당 여부만 판단). 그래서 기간 10년도 끌어내지 못한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고가 납부하여야 할 소득세액을 산정하였다" -/
  f1 : w.tax = .income
  /-- [s14] 원문: "원고가 채무자들로부터 얻은 과세연도별 이자수입을 인정한 다음, 이를 기초로 원고가 납부하여야 할 소득세액을 산정하였다" -/
  f2 : w.liable = .taxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "구 국세기본법 제26조의2 제1항 제1호의 사기 기타 부정한 행위에 해당한다고 판단하였다" -/
  a1 : w.fraudAct

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    fraudAct := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl⟩, ⟨trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2014Du2522
