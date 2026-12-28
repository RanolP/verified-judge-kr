import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2011-02-24 선고 2010도13801 (특정경제범죄가중처벌등에관한법률위반(횡령)·특정경제범죄가중처벌등에관한법률위반(수재등)·특정경제범죄가중처벌등에관한법률위반(배임)(일부인정된죄명:업무상배임)·특정경제범죄가중처벌등에관한법률위반(증재등)·상호저축은행법위반)

원문: precedent-kr `형사/대법원/대법원_2011-02-24_2010도13801.md` (sha256 `2fdc0a5f274dc2a5…`).
문장 대장: `docs/agg3/ledger/2010도13801.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2010Do13801

namespace I1

/-!
## 쟁점 2010도13801-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s17] 원문: "특정경제범죄 가중처벌 등에 관한 법률 위반(횡령)죄가 아닌 형법상 업무상횡령죄가 성립할 여지가 있을 뿐만 아니라"

**미증명** (court_undetermined): 법원은 피해자와 피해자별 피해액이 특정되지 않아 이득액에 따라 형법상 업무상횡령죄만 성립할 여지가 있다고 하고(s17), 석명과 심리를 다하지 않은 원심을 파기환송했다(s18).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제2호" -/
  f1 : w.law = .property
  /-- [s17] 원문: "이 부분 업무상횡령 범행" -/
  f2 : w.base = some .embezzlement
  /-- [s16] 원문: "[범죄일람표 Ⅵ]에 기재된 각 횡령금액" -/
  f3 : w.multi = some true
  /-- [s4] 원문: "2010. 9. 30. 선고" -/
  f4 : w.lowerOn = some 20100930

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OneCrime w → w.singleIntent ∧ w.sameMethod ∧ (w.victimsDiffer = some false ∨ w.sharedInterest) := by
  rintro (⟨h, _⟩ | ⟨_, h | ⟨h1, h2, ⟨h, _⟩ | h⟩⟩)
  · rw [hf.f3] at h; cases h
  · rw [hf.f2] at h; cases h
  · rw [hf.f1] at h; cases h
  · exact ⟨h1, h2, h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .embezzlement
    multi := some true
    lowerOn := some 20100930 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2010Do13801
