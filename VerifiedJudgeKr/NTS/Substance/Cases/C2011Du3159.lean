import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2013-04-11 선고 2011두3159 (법인세징수처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-04-11_2011두3159.md` (sha256 `b1155222704148cc…`).
문장 대장: `docs/nts14/ledger/2011두3159.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2011Du3159

namespace I1

/-!
## 쟁점 2011두3159-1 — 보정용

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s20] 원문: "원심의 이러한 판단은 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 실질 귀속자 판단이 다툼이다. 인정사실(자금·업무·시설)에서 "지배·관리 능력 없음"과 "실질 지배"를 끌어내는 일반 법리가 없고, 형식상 당사자·실질 주체라는 판단은 결론 자체다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "그 자금의 출처도 CVC 아시아 등이며" -/
  f1 : .behind ∈ w.funded
  /-- [s13] 원문: "투자의 진행은 CVC 아시아의 관계사인" -/
  f2 : .behind ∈ w.managed
  /-- [s12] 원문: "내국법인인 원고의 주식" -/
  f3 : .holder ∈ w.titled
  /-- [s15] 원문: "결국 CVC 아시아 등에 최종적으로 귀속되었다" -/
  f4 : .behind ∈ w.received

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "이러한 형식과 실질의 괴리는 조세회피의 목적에서 비롯되었으므로" -/
  a1 : w.avoidanceGap

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    funded := [.behind],
    managed := [.behind],
    titled := [.holder],
    received := [.behind],
    avoidanceGap := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I3

/-!
## 쟁점 2011두3159-3 — 보정용

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s32] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (rule_gap): 원천징수의무자가 실질 귀속자를 알 수 없었는지가 다툼이다. 실사·서명·이메일 사실에서 "알았다"를 끌어내는 규칙이 없고, 알았다는 판단 하나가 곧 결론이다. 이메일 등의 사실은 어휘에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s31] 원문: "매매계약서의 서명자도 CVC AP 소속 직원인 소외 1이었던" -/
  f1 : .behind ∈ w.managed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    managed := [.behind] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.Substance.Cases.C2011Du3159
