import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2006-05-26 선고 2006도1614 (특정경제범죄가중처벌등에관한법률위반(사기)·사기·유사수신행위의규제에관한법률위반·근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2006-05-26_2006도1614.md` (sha256 `40e32fd9bf03f851…`).
문장 대장: `docs/agg3/ledger/2006도1614.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2006Do1614

namespace I1

/-!
## 쟁점 2006도1614-1 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s11] 원문: "같은 취지인 원심의 판단은 정당하고, 거기에 상고이유로 주장하는 바와 같은 특경법 제3조 제1항 소정의 이득액에 관한 법리오해 등의 위법이 없다"

**미증명** (no_facts): 범행일도, 적용 법률이 '개정되기 전의 것'이라는 표기도 판결문에 없어 적용할 시행본(Applies)을 정할 수 없다. 투자금과 반환금의 액수, 적용한 호도 판결문에 없다. 또 s10은 투자금을 받을 때마다 따로 사기죄가 성립한다고 하면서 합계액을 이득액으로 보았는데, 어떤 죄수 관계(포괄일죄)로 묶었는지 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "특경법 제3조 제1항 소정의 이득액" -/
  f1 : w.law = .property
  /-- [s8] 원문: "판시 각 사기의 범죄사실" -/
  f2 : w.base = some .fraud
  /-- [s4] 원문: "2006. 2. 8. 선고" -/
  f3 : w.lowerOn = some 20060208

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "판시 각 사기의 범죄사실을 유죄로 인정한 조치는 정당한 것으로 수긍이 가고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w := by
  exact ⟨ha.a1, by simp [Covered, hf.f1, hf.f2]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    lowerOn := some 20060208
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2006Do1614
