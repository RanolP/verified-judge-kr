import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2000-04-20 선고 99도3822 (특정범죄가중처벌등에관한법률위반(조세))

원문: precedent-kr `형사/대법원/대법원_2000-04-20_99도3822.md` (sha256 `d4b4f4887947311c…`).
문장 대장: `docs/agg3/ledger/99도3822.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C99Do3822

namespace I1

/-!
## 쟁점 99도3822-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s19] 원문: "각 세액의 포탈시기가 같은 연도에 속하는지에 관하여는 이를 따져보지 아니한 채"

**미증명** (court_undetermined): 법원은 연간 포탈세액을 역년별로 합산해야 한다는 법리를 밝히고, 원심이 포탈시기가 같은 연도에 속하는지 따져보지 않았다며 다시 심리·판단하게 파기환송했다. 이 묶음이 가중처벌 조항에 해당하는지는 말하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "본항의 적용 여부를 판단하고 말았으니" -/
  f1 : w.law = .tax
  /-- [s9] 원문: "그 판시의 세액 포탈을 인정한 원심의 조치는 정당하고" -/
  f2 : w.base = some .taxEvasion
  /-- [s19] 원문: "1997년도 제1기분 부가가치세 85,655,318원 및 1997년도분 소득세 150,344,150원의 포탈행위" -/
  f3 : w.acts = [⟨.cash 85655318, .self, none, none, some (.vat1 1997)⟩, ⟨.cash 150344150, .self, none, none, some (.pit 1997)⟩]
  /-- [s4] 원문: "서울고법 1999. 8. 17. 선고" -/
  f4 : w.lowerOn = some 19990817

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "그 판시의 세액 포탈을 인정한 원심의 조치는 정당하고" -/
  a1 : w.baseCrime

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    acts := [⟨.cash 85655318, .self, none, none, some (.vat1 1997)⟩, ⟨.cash 150344150, .self, none, none, some (.pit 1997)⟩]
    lowerOn := some 19990817
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 99도3822-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s19] 원문: "각 세액의 포탈시기가 같은 연도에 속하는지에 관하여는 이를 따져보지 아니한 채"

**미증명** (court_undetermined): 법원은 연간 포탈세액을 역년별로 합산해야 한다는 법리를 밝히고, 원심이 포탈시기가 같은 연도에 속하는지 따져보지 않았다며 다시 심리·판단하게 파기환송했다. 이 묶음이 가중처벌 조항에 해당하는지는 말하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "본항의 적용 여부를 판단하고 말았으니" -/
  f1 : w.law = .tax
  /-- [s9] 원문: "그 판시의 세액 포탈을 인정한 원심의 조치는 정당하고" -/
  f2 : w.base = some .taxEvasion
  /-- [s19] 원문: "1997년도 제1, 2기분 부가가치세 264,068,477원 및 1997년도분 법인세 124,915,881원의 포탈행위" -/
  f3 : w.acts = [⟨.cash 264068477, .self, none, none, none⟩, ⟨.cash 124915881, .self, none, none, none⟩]
  /-- [s4] 원문: "서울고법 1999. 8. 17. 선고" -/
  f4 : w.lowerOn = some 19990817

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "그 판시의 세액 포탈을 인정한 원심의 조치는 정당하고" -/
  a1 : w.baseCrime

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    acts := [⟨.cash 264068477, .self, none, none, none⟩, ⟨.cash 124915881, .self, none, none, none⟩]
    lowerOn := some 19990817
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.AmountTier.Cases.C99Do3822
