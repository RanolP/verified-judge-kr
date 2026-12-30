import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2015-09-10 선고 2014도12619 (특정범죄가중처벌등에관한법률위반(조세)·특정경제범죄가중처벌등에관한법률위반(횡령)[일부인정된죄명:특정경제범죄가중처벌등에관한법률위반(배임)]·특정경제범죄가중처벌등에관한법률위반(배임))

원문: precedent-kr `형사/대법원/대법원_2015-09-10_2014도12619.md` (sha256 `b7d61656b42763f5…`).
문장 대장: `docs/agg3/ledger/2014도12619.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2014Do12619

namespace I1

/-!
## 쟁점 2014도12619-1 — 검증용(사후 검증)

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s59] 원문: "배임행위로 인하여 취득한 재산상 이익의 가액(이득액)을 산정할 수 없는 경우에 해당한다고 보아야 함에도"

**미증명** (rule_gap): 순환: 연대보증으로 얻은 이득액을 산정할 수 있는지가 바로 다툰 점이어서 unascertainable을 전제로 받을 수 없다. 주채무자에게 보증 당시 변제능력이 있었다는 사정(s57, s58)에서 산정 불능을 끌어내는 규칙이 없고, 보증을 보증한도액으로 보는 규칙(guarantee)을 그대로 쓰면 오히려 원심과 같은 액수가 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s59] 원문: "특정경제범죄법 위반(배임)죄의 이득액 산정에 관한 법리" -/
  f1 : w.law = .property
  /-- [s59] 원문: "특정경제범죄법 위반(배임)죄" -/
  f2 : w.base = some .breach
  /-- [s4] 원문: "서울고법 2014. 9. 12. 선고" -/
  f3 : w.lowerOn = some 20140912
  /-- [m1] 원문: "구 특정경제범죄 가중처벌 등에 관한 법률(2012. 2. 10. 법률 제11304호로 개정되기 전의 것) 제3조 제1항 제1호" -/
  f4 : w.citedOldBefore = some 20120210

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.exhaustive = false → w.unascertainable → Excluded w := by
  intro he h
  exact ⟨by simp [DomesticOk, hf.f1], Or.inr (Or.inr (Or.inl ⟨he, h⟩))⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    base := some .breach
    lowerOn := some 20140912
    citedOldBefore := some 20120210 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014도12619-2 — 검증용(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s47] 원문: "특정경제범죄법 제3조의 이득액에 관한 법리를 오해하거나 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어나는 등의 위법이 없다"

**미증명** (no_facts): 두 피해 회사에서 합계 87억 원이 넘는 자금이 약 3년에 걸쳐 나갔다고만 하고, 피해자별 액수, 정확한 합계, 행위일, 죄수, 적용한 호를 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s84] 원문: "○○ China, ○○I에 대한 각 특정경제범죄법 위반(횡령) 부분" -/
  f1 : w.law = .property
  /-- [s84] 원문: "특정경제범죄법 위반(횡령) 부분" -/
  f2 : w.base = some .embezzlement
  /-- [s4] 원문: "서울고법 2014. 9. 12. 선고" -/
  f3 : w.lowerOn = some 20140912

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s41] 원문: "공소사실을 유죄로 인정하였는데, 원심의 이러한 판단은 위 법리에 따른 것으로 정당하고" -/
  a1 : w.baseCrime

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    base := some .embezzlement
    lowerOn := some 20140912
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2014도12619-3 — 검증용(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s33] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 연도별 포탈세액, 기수일, 적용한 호를 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s84] 원문: "각 특정범죄가중법 위반(조세) 부분" -/
  f1 : w.law = .tax
  /-- [s33] 원문: "조세포탈죄의 성립에 관한 법리" -/
  f2 : w.base = some .taxEvasion
  /-- [s4] 원문: "서울고법 2014. 9. 12. 선고" -/
  f3 : w.lowerOn = some 20140912

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s33] 원문: "원심의 위와 같은 판단은 정당하고" -/
  a1 : w.baseCrime

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    lowerOn := some 20140912
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I3

end VJK.Crim.AmountTier.Cases.C2014Do12619
