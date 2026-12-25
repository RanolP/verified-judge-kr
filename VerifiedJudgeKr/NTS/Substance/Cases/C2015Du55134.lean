import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2017-07-11 선고 2015두55134 (경정거부처분취소·법인세원천징수처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-07-11_2015두55134_55141.md` (sha256 `e9a5359f861d6bd0…`).
문장 대장: `docs/nts14/ledger/2015두55134.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2015Du55134

namespace I1

/-!
## 쟁점 2015두55134-1 — 검증용(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s31] 원문: "원고 에스씨에이가 도관에 불과하여"

**미증명** (rule_gap): 실질 귀속자 판단이 다툼이다. 2008두8499의 세 요건(지배·관리 능력 없음, 실질 지배, 회피 목적 괴리)은 판단의 묶음이고 인정사실에서 끌어내는 일반 법리가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "2003. 8. 21." -/
  f1 : w.date = some 20030821
  /-- [s29] 원문: "소속 직원이 없고" -/
  f2 : w.holderNoStaff
  /-- [s28] 원문: "이 사건 상위투자자들의 자금으로 조달되었고" -/
  f3 : .behind ∈ w.funded
  /-- [s28] 원문: "원고 에스씨에이의 명의로 되어 있지만" -/
  f4 : .holder ∈ w.titled

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s27] 원문: "주식양도소득에 대한 과세면제 혜택을 받을 목적으로" -/
  a1 : w.avoidanceGap

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    funded := [.behind],
    titled := [.holder],
    date := some 20030821,
    holderNoStaff := True,
    avoidanceGap := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2015두55134-2 — 검증용(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s40] 원문: "원심의 위와 같은 판단"

**미증명** (rule_gap): 상위투자자가 법인세법상 외국법인인지(사법상 구성원과 독립된 권리·의무 귀속주체)가 다툼이다. 설립국 법령·실질을 보라는 법리뿐이고 해당 판단은 결론 자체다. 단체의 법적 속성은 어휘에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "그들 명의로 소송을 제기할 수도 있었다" -/
  f1 : .third ∈ w.titled

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.third] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Substance.Cases.C2015Du55134
