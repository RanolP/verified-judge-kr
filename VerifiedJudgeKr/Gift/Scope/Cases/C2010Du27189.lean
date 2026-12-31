import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2013-01-24 선고 2010두27189 (증여세연대납세의무자지정통지처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-01-24_2010두27189.md` (sha256 `a953d3eb07255325…`).
문장 대장: `docs/gift2/ledger/2010두27189.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2010Du27189

namespace I1

/-!
## 쟁점 2010두27189-1 — 보정용

법원의 결론: 과세할 수 없다
[s15] 원문: "이 사건 처분이 적법하다고 판단한 데에는 미성년자의 법정대리인이 한 이해상반행위의 성립 및 그 효력에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: self_dealing_parent, void_gift
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고의 모 소외 2가 미성년자인 원고의 법정대리인으로서" -/
  f1 : w.guardianOfMinor
  /-- [s14] 원문: "원고의 모 소외 2가 그 지분을 소외 2 자신의 명의로 이전한 행위" -/
  f2 : w.wardPropertyToSelf
  /-- [s14] 원문: "특별대리인에 의하여 행하지 아니한 이상" -/
  f3 : ¬ w.specialRepresentative

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "특별대리인에 의하여 행하지 아니한 이상 무효라고 할 것이다" -/
  a1 : ¬ w.wardRatified

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NotChargeable w := by
  exact Or.inr (Or.inl (Or.inl ⟨hf.f1, hf.f2, hf.f3, ha.a1⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    guardianOfMinor := True, wardPropertyToSelf := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.ScopeLedger.Cases.C2010Du27189
