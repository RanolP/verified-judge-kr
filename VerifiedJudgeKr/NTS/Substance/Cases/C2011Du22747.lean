import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2013-10-24 선고 2011두22747 (법인세징수처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-10-24_2011두22747.md` (sha256 `7c88e38676cb2ac2…`).
문장 대장: `docs/nts14/ledger/2011두22747.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2011Du22747

namespace I1

/-!
## 쟁점 2011두22747-1 — 보정용

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s14] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 실질 귀속자 판단이 다툼이다. 인정사실(자금·업무·시설)에서 "지배·관리 능력 없음"과 "실질 지배"를 끌어내는 일반 법리가 없고, 형식상 당사자·실질 주체라는 판단은 결론 자체다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "각각 50%를 투자하여" -/
  f1 : .behind ∈ w.funded
  /-- [s12] 원문: "1998. 8. 3." -/
  f2 : w.date = some 19980803

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "이러한 형식과 실질의 괴리는 오로지 조세회피의 목적에서 비롯되었으므로" -/
  a1 : w.avoidanceGap

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    funded := [.behind],
    date := some 19980803,
    avoidanceGap := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011두22747-2 — 보정용

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s20] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 원천징수의무자가 실질 귀속자를 알 수 없었는지가 다툼이다. 협의 경위와 적부심사에서의 자인에서 "알았다"를 끌어내는 규칙이 없고, 알았다는 판단 하나가 곧 결론이다. 귀속 자체도 쟁점 1에서 미증명이다. 자인 사실은 어휘에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "원고와 WP의 협의를 거쳐 소외 회사의 이 사건 전환사채 취득이 결정되었고" -/
  f1 : .behind ∈ w.managed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    managed := [.behind] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Substance.Cases.C2011Du22747
