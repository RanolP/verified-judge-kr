import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2013-11-28 선고 2013두12362 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-11-28_2013두12362.md` (sha256 `f2b3000b5f013d6a…`).
문장 대장: `docs/nts47/ledger/2013두12362.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C2013Du12362

namespace I1

/-!
## 쟁점 2013두12362-1 — 보정용

법원의 결론: 위법
[s17] 원문: "‘부당한 방법’으로 과세표준을 과소신고한 경우에 해당한다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: purposeAndAct
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "원고가 2007사업연도 및 2008사업연도에 익금을 과소계상한 행위" -/
  f1 : w.kind = some .underReport

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "그 행위가 조세포탈의 목적에서 비롯된 것으로 단정하기도 어려워" -/
  a1 : ¬ w.evasionPurposeShown

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ HeavyLawful w := by
  intro h
  exact ha.a1 h.2.2.1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .underReport }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.PenaltyKind.Cases.C2013Du12362
