import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2023-04-27 선고 2020도16431 (노동조합및노동관계조정법위반·근로기준법위반·남녀고용평등과일·가정양립지원에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_2023-04-27_2020도16431.md` (sha256 `a4be716ebd88ae5c…`).
문장 대장: `docs/wage36/ledger/2020도16431.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2020Do16431

namespace I1

/-!
## 쟁점 2020도16431-1 — 검증용(사후 검증)

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s31] 원문: "피고인에게 연장근로수당 미지급으로 인한 근로기준법 위반의 고의를 인정할 수 있다"

**미증명** (no_facts): 대법원은 탄력적 근로시간제가 유효하게 도입되지 않아 연장근로수당 지급의무가 있고 다툴 만한 근거가 없어 고의가 인정된다는 점만 판단하고 파기환송했다. 피고인의 지위(회사를 운영한다는 것은 공소사실 요지 s11에만 있다), 근로자들의 퇴직과 퇴직일, 14일 이내에 지급하지 않았다는 인정은 판결문에 없다(s25는 '지급하지 아니하였다'고만 한다). 그래서 Offense w를 끌어낼 수 없다. 고의 부정 사유의 배척(¬ NoIntent w)은 판단 전제 a2를 되풀이하는 것이어서 그것만으로는 목표가 되지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "[2] 구 근로기준법(2017. 11. 28. 법률 제15108호로 개정되기 전의 것) 제36조" -/
  f1 : w.charge = .lsa

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "피고인은 근로기준법이 정한 기준근로시간을 초과한 연장근로에 대하여 연장근로수당을 지급하였어야 한다" -/
  a1 : w.owed
  /-- [s31] 원문: "다툴 만한 근거가 있다고 보이지 아니하므로" -/
  a2 : ¬ w.disputable

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    owed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2020Do16431
