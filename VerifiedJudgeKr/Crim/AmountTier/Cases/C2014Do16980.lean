import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2015-04-23 선고 2014도16980 (특정경제범죄가중처벌등에관한법률위반(사기)·사기·사문서위조·위조사문서행사·공정증서원본불실기재방조)

원문: precedent-kr `형사/대법원/대법원_2015-04-23_2014도16980.md` (sha256 `05ab8be59dca7720…`).
문장 대장: `docs/agg3/ledger/2014도16980.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2014Do16980

namespace I1

/-!
## 쟁점 2014도16980-1 — 검증용(사후 검증)

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s16] 원문: "특정경제범죄 가중처벌 등에 관한 법률 제3조 소정의 이득액과 사기죄의 죄수에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있다"

**미증명** (no_facts): 순환: 피해자들의 피해법익이 독립한지가 다툰 점이어서 s15의 평가(¬ sharedInterest)를 전제로 받지 않았다. 또 피해자별 이득액이 5억 원에 못 미친다는 구절이 없어(채권최고액 7억 원과 지분 3분의 1만 있다) 그 평가를 받아도 Excluded가 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "특정경제범죄 가중처벌 등에 관한 법률위반(사기)죄로 의율하였으니" -/
  f1 : w.law = .property
  /-- [s16] 원문: "피해자들에 대한 각 사기죄" -/
  f2 : w.base = some .fraud
  /-- [s14] 원문: "매매계약서 및 근저당권설정계약서 등에 피해자들별로 각각 서명·날인한 사실" -/
  f3 : w.victimsDiffer = some true
  /-- [s12] 원문: "2011. 9. 5. 공소외 4와 위 부동산에 관한 근저당권설정계약을 맺은 사실" -/
  f4 : w.endedNotBefore = some 20110905
  /-- [s4] 원문: "2014. 11. 20. 선고" -/
  f5 : w.lowerOn = some 20141120
  /-- [s15] 원문: "같은 일시, 장소에서 피해자들로부터 각 재산상 이익을 편취한 행위는 사회관념상 1개의 행위로 평가할 수 있으므로" -/
  f6 : w.multi = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.sharedInterest ∨ (Separate w ∧ ¬ OneCrime w) := by
  by_cases hs : w.sharedInterest
  · exact Or.inl hs
  · have h : Separate w := Or.inl ⟨hf.f1, ⟨_, hf.f2, by decide⟩, hf.f3, Or.inr hf.f6, hs⟩
    exact Or.inr ⟨h, not_oneCrime_of_separate w (by rw [hf.f1]; decide) h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    victimsDiffer := some true
    endedNotBefore := some 20110905
    lowerOn := some 20141120
    multi := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2014Do16980
