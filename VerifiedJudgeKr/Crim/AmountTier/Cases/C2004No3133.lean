import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 서울고등법원 2005-03-15 선고 2004노3133 (특정경제범죄가중처벌등에관한법률위반(사기)(인정된죄명:사기))

원문: precedent-kr `형사/하급심/서울고등법원_2005-03-15_2004노3133.md` (sha256 `d3bd965f9dcf34e8…`).
문장 대장: `docs/agg3/ledger/2004노3133.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2004No3133

namespace I1

/-!
## 쟁점 2004노3133-1 — 보정용

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s36] 원문: "특정경제범죄가중처벌등에관한법률위반(사기)죄에 해당한다고 볼 만한 범죄의 증명이 없는 경우에 해당하므로"

**미증명** (rule_gap): 순환: 주식의 가액이 직권판단의 대상이고 4억 원은 그에 대한 법원의 평가(s24)이므로 acts로 받지 않았다. 규칙에는 당사자가 정한 양도가액을 특별한 사정이 없는 한 주식의 객관적 가치로 본다는 법리(s22)가 없어, 양도가액 4억 원이라는 사실(s18)에서 시가를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "특정경제범죄가중처벌등에관한법률위반(사기)죄로 의율한" -/
  f1 : w.law = .property
  /-- [s32] 원문: "형법 제347조 제1항" -/
  f2 : w.base = some .fraud
  /-- [s18] 원문: "공소외 3 주식회사에 대한 주식양도계약을 체결한" -/
  f3 : w.multi = some false
  /-- [s18] 원문: "2004. 6. 26.까지 주주명의개서 및 대표이사 변경등기를 마친" -/
  f4 : w.endedOn = some 20040626
  /-- [s5] 원문: "2004. 11. 12. 선고" -/
  f5 : w.lowerOn = some 20041112
  /-- [s18] 원문: "피해자 공소외 4로부터" -/
  f6 : w.victimsDiffer = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "주식양도계약을 통한 사기행위에 공동으로 가공하였다고 넉넉히 인정할 수 있으므로" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : (w.exhaustive = true ∧ w.acts = [⟨.asset 400000000, .self, none, none, none⟩]) → Excluded w := by
  rintro ⟨h1, h2⟩
  refine ⟨by intro hl; simp [hf.f1] at hl, Or.inl ⟨400000000, ⟨h1, ?_⟩, ?_⟩⟩
  · simp only [hf.f1]
    exact ⟨Or.inl ⟨hf.f3, by intro _ h; rw [hf.f6] at h; cases h⟩, Or.inr (Or.inl hf.f3), by simp [countedActs, hf.f1, h2, sumActs, Gain.value]⟩
  · simp only [Applies, hf.f1, hf.f4, hf.f5]
    exact ⟨by decide, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    multi := some false
    endedOn := some 20040626
    lowerOn := some 20041112
    victimsDiffer := some false
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2004No3133
