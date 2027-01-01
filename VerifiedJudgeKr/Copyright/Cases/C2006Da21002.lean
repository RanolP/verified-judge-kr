import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2006-12-22 선고 2006다21002 (손해배상(지))

원문: precedent-kr `민사/대법원/대법원_2006-12-22_2006다21002.md` (sha256 `cd4011537b9df58f…`).
문장 대장: `docs/copyright/ledger/2006다21002.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2006Da21002

namespace I1

/-!
## 쟁점 2006다21002-1 — 보정용

법원의 결론: 이용허락의 효력을 다툴 수 없음
[s9] 원문: "이용허락계약의 효력을 다툴 수 없다는 취지로 판단하였음은 정당한 것으로 수긍할 수 있고"

**미증명** (rule_gap): 신탁계약 해석(저작자에게 이용허락권을 묵시적으로 유보)의 문제다. 원심의 계약 해석 판단 자체가 결론이고, 유보를 인정하는 일반 법리가 판결문에 없다.
-/

end I1

namespace I2

/-!
## 쟁점 2006다21002-2 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s14] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (rule_gap): 편집음반이 이용허락 범위에 드는지의 계약 해석이다. [s12]의 법리는 여러 사정을 종합하는 것이어서 원자 사실에서 결론을 끌어내는 규칙이 없고, "범위에 포함" 판단은 결론이라 전제로 받지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 편집음반’이라고 한다)은 모두 ‘베이비복스’에 의하여 실연된 곡들을 수록한 것으로서" -/
  f1 : w.copiedAndDistributed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    copiedAndDistributed := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2006다21002-3 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s18] 원문: "원고의 주장을 배척하였음은 정당하고"

**미증명** (rule_gap): 곡 일부 생략·혼합 수록이 이용허락 범위를 벗어나는지의 문제다. 생략 부분이 저작자의 창작 부분이 아니라는 것과 음악적 영감이 변질되지 않았다는 평가에서 범위 내라는 결론을 끌어내는 일반 법리가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "편집음반은 가수의 노래와 반주는 바꾸지 않고" -/
  f1 : w.copiedAndDistributed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    copiedAndDistributed := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2006다21002-4 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s19] 원문: "편집저작물 작성권을 침해당하였음을 이유로 피고들에게 그 손해의 배상을 구할 수는 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "편집저작물 작성권을 침해당하였음을 이유로" -/
  f1 : w.claimsCompilationRight
  /-- [s19] 원문: "이 사건 음악저작물의 저작재산권을 신탁받은 원고" -/
  f2 : w.economicRightsAssigned
  /-- [m1] 원문: "저작권법(2006. 12. 28. 법률 제8101호로 전문 개정되기 전의 것) 제21조, 제41조 제2항" -/
  f3 : w.lawBefore8101

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "편집저작물을 작성할 권리까지 이전받았다고 인정할 만한 자료가 없으므로" -/
  a1 : ¬ w.compilationRightTransferred

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : CompilationRightNotInfringed w := by
  exact .notTransferred hf.f1 hf.f2 ha.a1 hf.f3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimsCompilationRight := True
    economicRightsAssigned := True
    lawBefore8101 := True
    compilationRightTransferred := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Copyright.Ledger.Cases.C2006Da21002
