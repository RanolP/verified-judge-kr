import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2016-10-27 선고 2016도11318 (특정경제범죄가중처벌등에관한법률위반(사기))

원문: precedent-kr `형사/대법원/대법원_2016-10-27_2016도11318.md` (sha256 `73b6e24fefae7821…`).
문장 대장: `docs/agg3/ledger/2016도11318.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2016Do11318

namespace I1

/-!
## 쟁점 2016도11318-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "형법상 사기죄만 성립할 여지를 배제할 수 없다"

**미증명** (court_undetermined): 법원은 범의의 단일성·계속성과 범행방법의 동일성을 '쉽게 단정할 수 없다'(s12), 형법상 사기죄만 성립할 여지를 '배제할 수 없다'(s13)고 하고 심리미진 등을 이유로 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제2호" -/
  f1 : w.law = .property
  /-- [s11] 원문: "「특정경제범죄 가중처벌 등에 관한 법률」위반(사기)의 죄책" -/
  f2 : w.base = some .fraud
  /-- [s12] 원문: "순번 2번과 3번 범행 사이는 약 1년, 순번 5번과 6번 범행 사이는 약 2년 7개월" -/
  f3 : w.multi = some true
  /-- [s4] 원문: "2016. 6. 30. 선고" -/
  f4 : w.lowerOn = some 20160630

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OneCrime w → w.singleIntent ∧ w.sameMethod := by
  rintro (⟨h, _⟩ | ⟨_, h | ⟨h1, h2, _⟩⟩)
  · rw [hf.f3] at h; cases h
  · rw [hf.f2] at h; cases h
  · exact ⟨h1, h2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    multi := some true
    lowerOn := some 20160630 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2016Do11318
