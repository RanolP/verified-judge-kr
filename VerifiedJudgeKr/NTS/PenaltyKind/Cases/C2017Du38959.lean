import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2021-02-18 선고 2017두38959 (법인세등부과처분취소[피고 이사회 규정에 의하면 보증행위에 관하여 이사회 결의를 거쳐야 하는데, 피고 대표이사가 이사회 결의를 거치지 않고 원고에게 피고가 甲의 채무를 보증한다는 의미의 확인서를 작성해 준 경우, 원고가 피고를 상대로 위 확인서에 기한 보증채무의 이행을 구한 사안])

원문: precedent-kr `세무/대법원/대법원_2021-02-18_2017두38959.md` (sha256 `5b99fa0748699f43…`).
문장 대장: `docs/nts47/ledger/2017두38959.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C2017Du38959

namespace I3

/-!
## 쟁점 2017두38959-3 — 검증용(사후 검증)

법원의 결론: 위법
[s89] 원문: "일반과소신고가산세액을 초과하는 부당과소신고가산세의 제재를 가할 수 없다"

이 판결이 스스로 세운 법리로 증명함: employeeFraud
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "일반과소신고가산세액을 초과하는 부당과소신고가산세 및 납부불성실가산세를 더하여" -/
  f1 : w.kind = some .underReport
  /-- [s19] 원문: "원고의 법인사업부 본부장, 전무로 근무하면서" -/
  f2 : w.actorNonRepresentative = some true
  /-- [s20] 원문: "원고 법인을 기망하였고 이에 속은 원고 법인으로 하여금 엔젤인포 명의 계좌로 위 각 돈을 송금하게 하여 이를 편취하였다" -/
  f3 : w.companyVictim = some true
  /-- [s20] 원문: "대표이사 소외 3과 공모하여" -/
  f4 : w.counterpartColluded = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s88] 원문: "원고 법인이 이들의 부정한 행위를 쉽게 인식하거나 예상할 수 없었다고 보인다" -/
  a1 : ¬ w.taxpayerCouldForesee

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ HeavyLawful w := by
  intro h
  exact h.2.2.2.2 ⟨hf.f2, hf.f3, hf.f4, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .underReport
    actorNonRepresentative := some true
    companyVictim := some true
    counterpartColluded := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.PenaltyKind.Cases.C2017Du38959
