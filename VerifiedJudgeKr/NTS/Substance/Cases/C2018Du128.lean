import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2018-12-13 선고 2018두128 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-12-13_2018두128.md` (sha256 `5d1b8fc54025ab5f…`).
문장 대장: `docs/nts14/ledger/2018두128.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2018Du128

namespace I1

/-!
## 쟁점 2018두128-1 — 검증용(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s24] 원문: "원고에게 실질적으로 귀속되었다고 보는 것이 타당하다"

**미증명** (rule_gap): 실질 귀속자 판단이 다툼이다. 2008두8499의 세 요건(지배·관리 능력 없음, 실질 지배, 회피 목적 괴리)은 판단의 묶음이고 인정사실에서 끌어내는 일반 법리가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "2001년경" -/
  f1 : w.date = some 20010101
  /-- [s14] 원문: "원고가 Golden Quarter의 주식을 모두 소유하고" -/
  f2 : .behind ∈ w.funded
  /-- [s20] 원문: "원고만이 위 회사들 명의로 하는 투자 의사결정을 하였다" -/
  f3 : .behind ∈ w.managed
  /-- [s16] 원문: "명의 계좌의 인출서명권을 보유하였다" -/
  f4 : .holder ∈ w.titled

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "소득세를 회피할 목적에서 비롯된" -/
  a1 : w.avoidanceGap

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    funded := [.behind],
    managed := [.behind],
    titled := [.holder],
    date := some 20010101,
    avoidanceGap := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I4

/-!
## 쟁점 2018두128-4 — 검증용(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s71] 원문: "실질적으로 귀속된 것으로 보는 것이 타당하다"

**미증명** (rule_gap): 실질 귀속자 판단이 다툼이다. 2008두8499의 세 요건(지배·관리 능력 없음, 실질 지배, 회피 목적 괴리)은 판단의 묶음이고 인정사실에서 끌어내는 일반 법리가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s62] 원문: "2008년 당시" -/
  f1 : w.date = some 20080101
  /-- [s67] 원문: "원고만이 위 회사들 명의로 하는 투자 의사결정을 하였다" -/
  f2 : .behind ∈ w.managed
  /-- [s63] 원문: "Crest 명의 계좌의 인출서명권" -/
  f3 : .holder ∈ w.titled
  /-- [s65] 원문: "아무런 제약을 받지 않았다" -/
  f4 : .behind ∈ w.operated

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s70] 원문: "소득세를 회피할 목적에서 비롯된" -/
  a1 : w.avoidanceGap

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    managed := [.behind],
    titled := [.holder],
    operated := [.behind],
    date := some 20080101,
    avoidanceGap := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

namespace I6

/-!
## 쟁점 2018두128-6 — 검증용(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s173] 원문: "원고에게 실질적으로 귀속되었다고 보는 것이 타당하다"

**미증명** (rule_gap): 실질 귀속자 판단이 다툼이다. 2008두8499의 세 요건(지배·관리 능력 없음, 실질 지배, 회피 목적 괴리)은 판단의 묶음이고 인정사실에서 끌어내는 일반 법리가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s165] 원문: "원고만이 위 회사들 명의로 하는 투자 의사결정을 하였다" -/
  f1 : .behind ∈ w.managed
  /-- [s163] 원문: "아무런 제약을 받지 않았다" -/
  f2 : .behind ∈ w.operated
  /-- [s161] 원문: "명의 계좌의 인출서명권을 보유하였다" -/
  f3 : .holder ∈ w.titled

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s171] 원문: "소득세를 회피할 목적에서 비롯된 것으로 볼 수 있고" -/
  a1 : w.avoidanceGap

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    managed := [.behind],
    operated := [.behind],
    titled := [.holder],
    avoidanceGap := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I6

end VJK.NTS.Substance.Cases.C2018Du128
