import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2000-07-07 선고 2000도1899 (특정경제범죄가중처벌등에관한법률위반(사기)·방문판매등에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_2000-07-07_2000도1899.md` (sha256 `96ac4baee4cd90a3…`).
문장 대장: `docs/agg3/ledger/2000도1899.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2000Do1899

namespace I1

/-!
## 쟁점 2000도1899-1 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s16] 원문: "피해자별 이득액의 합산액을 기준으로 하여 특정경제범죄가중처벌등에관한법률위반죄를 적용한 원심의 조치는 옳고"

**미증명** (no_facts): 범행일도, 적용 법률이 '개정되기 전의 것'이라는 표기도 판결문에 없어 적용할 시행본(Applies)을 정할 수 없다. 편취액('판시 금액')과 적용한 호도 판결문에 없어 이득액을 정할 수 없다. 여러 피해자에 대한 상습사기가 하나의 죄라는 것까지는 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "특정경제범죄가중처벌등에관한법률위반죄를 적용한" -/
  f1 : w.law = .property
  /-- [s16] 원문: "특정경제범죄가중처벌등에관한법률위반(상습사기)죄" -/
  f2 : w.base = some .habitual
  /-- [s16] 원문: "피해자별 이득액의 합산액" -/
  f3 : w.multi = some true
  /-- [s12] 원문: "판시 각 피해자들에 대하여 그 판시 금액을 편취하였다" -/
  f4 : w.victimsDiffer = some true
  /-- [s4] 원문: "2000. 4. 20. 선고" -/
  f5 : w.lowerOn = some 20000420

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "특정경제범죄가중처벌등에관한법률위반(상습사기)죄의 범죄사실을 인정한 원심의 조치는 위의 법리에 따른 것으로 정당하고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w ∧ OneCrime w := by
  exact ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], Or.inr ⟨hf.f3, Or.inl hf.f2⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .habitual
    multi := some true
    victimsDiffer := some true
    lowerOn := some 20000420
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2000Do1899
