import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1994-10-07 선고 93누15588 (토지초과이득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-10-07_93누15588.md` (sha256 `c7832f7dd591ab98…`).
문장 대장: `docs/nts15/ledger/93누15588.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C93Nu15588

namespace I1

/-!
## 쟁점 93누15588-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s14] 원문: "소급과세의 문제와는 아무런 관련이 없고"

이 판결이 스스로 세운 법리로 증명함: correction_not_retro
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "위 조사지침 제12조의3에 근거하여 위법한 당초의 개별지가결정을 취소하고 새로운 개별지가를 결정한 것" -/
  a1 : w.ruleKind = .valuationCorrection

theorem holding (w : World) (ha : Assessments w) : ¬ RetroBreach w := by
  exact no_retro_of_kind w (by simp [ha.a1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ruleKind := .valuationCorrection }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 93누15588-2 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s14] 원문: "신의성실의 원칙 또는 신뢰보호의 원칙에 어긋난다고 할 수 없다"

**미증명** (other): [순환-B] 판단 하나가 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "위법한 당초의 개별지가결정을 취소하고 새로운 개별지가를 결정한" -/
  f1 : w.reliedActs = [.other]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "신의성실의 원칙 또는 신뢰보호의 원칙에 어긋난다고 할 수 없다" -/
  a1 : ¬ w.expressesView .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.other] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.GoodFaith.Cases.C93Nu15588
