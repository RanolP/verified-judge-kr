import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1995-11-07 선고 95누10525 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-11-07_95누10525.md` (sha256 `d1b5daa984e74c29…`).
문장 대장: `docs/nts15/ledger/95누10525.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C95Nu10525

namespace I1

/-!
## 쟁점 95누10525-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s11] 원문: "허용될 수 없는 것이라고 말할 수 없다"

**미증명** (other): [순환-B] 여신운용규정을 피하려 명의신탁 등기를 한 것(s9)과 그 뒤의 다른 주장이 함께 살펴졌다(s11). 뒤늦은 다툼은 법리로 배제되지만 규제를 피한 등기를 다루는 규칙이 없어 판단에 기댄다(95누18383, 2005두2087과 같은 처리).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이를 회피할 목적으로 소외 회사에게 명의신탁한 것에 불과하여" -/
  f1 : w.betrayalGrounds = [.evasiveRegistration, .laterContest]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "신의칙 또는 금반언의 원칙에 비추어 허용될 수 없는 것이라고 말할 수 없다" -/
  a1 : ¬ w.severe .evasiveRegistration

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    betrayalGrounds := [.evasiveRegistration, .laterContest] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C95Nu10525
