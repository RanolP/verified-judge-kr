import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2013-07-11 선고 2010두20966 (법인세징수처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-07-11_2010두20966.md` (sha256 `7a616e1d2d015f36…`).
문장 대장: `docs/nts14/ledger/2010두20966.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2010Du20966

namespace I2

/-!
## 쟁점 2010두20966-2 — 보정용

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s26] 원문: "실질적인 귀속자로 볼 수 없다고 본 부분은 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 실질 귀속자 판단이 다툼이다. 인정사실(자금·업무·시설)에서 "지배·관리 능력 없음"과 "실질 지배"를 끌어내는 일반 법리가 없고, 형식상 당사자·실질 주체라는 판단은 결론 자체다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "설립 당시 자본금이 1달러였고" -/
  f1 : w.holderCapital = some 1
  /-- [s20] 원문: "별도의 사무실이나 직원이 없었고" -/
  f2 : w.holderNoStaff = true
  /-- [s19] 원문: "그 취득자금은 모회사로부터의 차입금으로 충당되었고" -/
  f3 : .behind ∈ w.funded
  /-- [s21] 원문: "원고에게 이 사건 주식을" -/
  f4 : .holder ∈ w.titled
  /-- [s21] 원문: "2005. 4. 15." -/
  f5 : w.date = some 20050415

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    funded := [.behind],
    titled := [.holder],
    holderCapital := some 1,
    holderNoStaff := true,
    date := some 20050415 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2010두20966-3 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s31] 원문: "심리하여 이 사건 양도소득에 대하여 케이에프비 엘피를 납세의무자로 하여 법인세를 과세하여야 하는지 아니면 케이에프비 엘피의 구성원들인 투자자 281명을 납세의무자로 하여 소득세를 과세하여야 하는지를 판단하였어야 했다"

**미증명** (court_undetermined): 케이에프비 엘피가 외국법인인지 심리하라며 파기환송했다. 이 쟁점의 holder는 케이에프비 엘피다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "제일은행의 경영에 참여한" -/
  f1 : .holder ∈ w.operated

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "실질적으로 지배·관리할 능력이 없는 명목상의 영리단체에 불과하다고 할 수 없다" -/
  a1 : ¬ w.holderIncapable

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    operated := [.holder],
    holderIncapable := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.Substance.Cases.C2010Du20966
