import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2011-01-27 선고 2010도1191 (특정범죄가중처벌등에관한법률위반(조세)·특정범죄가중처벌등에관한법률위반(뇌물)·뇌물공여·입찰방해·배임증재)

원문: precedent-kr `형사/대법원/대법원_2011-01-27_2010도1191.md` (sha256 `0b98256dd739ab70…`).
문장 대장: `docs/agg3/ledger/2010도1191.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2010Do1191

namespace I1

/-!
## 쟁점 2010도1191-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s52] 원문: "2005년도 양도소득세 포탈로 인한 특정범죄 가중처벌 등에 관한 법률 위반(조세)죄와 2007년도 공소외 1 주식회사 관련 양도소득세 포탈로 인한 조세포탈 부분은 파기되어야 할 것인데"

**미증명** (court_undetermined): 양도소득세 포탈세액의 산정(주식의 취득시기에 관한 심리 미진, 중소기업 세율의 잘못)을 이유로 파기환송하여 포탈세액과 가중처벌 여부를 환송심에 맡겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s52] 원문: "2005년도 양도소득세 포탈로 인한 특정범죄 가중처벌 등에 관한 법률 위반(조세)죄" -/
  f1 : w.law = .tax
  /-- [s52] 원문: "양도소득세 포탈" -/
  f2 : w.base = some .taxEvasion
  /-- [s4] 원문: "서울고법 2010. 1. 8. 선고" -/
  f3 : w.lowerOn = some 20100108
  /-- [m1] 원문: "구 특정범죄 가중처벌 등에 관한 법률(2010. 1. 1. 법률 제9919호로 개정되기 전의 것) 제8조" -/
  f4 : w.citedOldBefore = some 20100101

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    lowerOn := some 20100108
    citedOldBefore := some 20100101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010도1191-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s52] 원문: "2007년도 공소외 1 주식회사 관련 양도소득세 포탈 부분은 2007년도 APC 관련 종합소득세 포탈 부분과 특정범죄 가중처벌 등에 관한 법률 위반(조세)죄의 포괄일죄의 관계에 있고"

**미증명** (court_undetermined): 양도소득세 포탈세액의 산정(주식의 취득시기에 관한 심리 미진, 중소기업 세율의 잘못)을 이유로 파기환송하여 포탈세액과 가중처벌 여부를 환송심에 맡겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s52] 원문: "특정범죄 가중처벌 등에 관한 법률 위반(조세)죄의 포괄일죄의 관계에 있고" -/
  f1 : w.law = .tax
  /-- [s52] 원문: "양도소득세 포탈" -/
  f2 : w.base = some .taxEvasion
  /-- [s4] 원문: "서울고법 2010. 1. 8. 선고" -/
  f3 : w.lowerOn = some 20100108
  /-- [m1] 원문: "구 특정범죄 가중처벌 등에 관한 법률(2010. 1. 1. 법률 제9919호로 개정되기 전의 것) 제8조" -/
  f4 : w.citedOldBefore = some 20100101

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    lowerOn := some 20100108
    citedOldBefore := some 20100101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.AmountTier.Cases.C2010Do1191
