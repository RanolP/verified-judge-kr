import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2006-07-13 선고 2004두6211 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-07-13_2004두6211.md` (sha256 `54cf7d10392566a3…`).
원심: 서울고등법원 2004-05-12 선고 2003누4456, precedent-kr `세무/하급심/서울고등법원_2004-05-12_2003누4456.md` (sha256 `c228468393f62dd6…`).
제1심: 수원지방법원 2003-01-29 선고 2002구합1978, precedent-kr `세무/하급심/수원지방법원_2003-01-29_2002구합1978.md` (sha256 `66d350e610e0b146…`).
문장 대장: `docs/cit52/ledger/2004두6211.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2004Du6211

namespace I2

/-!
## 쟁점 2004두6211-2 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s17] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 되고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s16] 원문: "이 사건 주식을 양도한 것" -/
  f3 : w.form = .transfer
  /-- [제1심 수원지방법원 2003-01-29 선고 2002구합1978 · b11] 원문: "비상장주식 100만 주 중 55만 주를 보유하고 있던 중"
  상급심이 수긍함: [s17] "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 되고" -/
  f4 : w.asset = .unlistedShare
  /-- [제1심 수원지방법원 2003-01-29 선고 2002구합1978 · b11] 원문: "1999. 7. 13. 원고 회사의 대주주인 소외"
  상급심이 수긍함: [s17] "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 되고" -/
  f5 : w.actDate = 19990713
  /-- [제1심 수원지방법원 2003-01-29 선고 2002구합1978 · b12] 원문: "총 1억 원(1주당 가액 약 278원)에 양도하였다"
  상급심이 수긍함: [s17] "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 되고" -/
  f6 : w.price = 100000000
  /-- [제1심 수원지방법원 2003-01-29 선고 2002구합1978 · b18] 원문: "삼성주식 매매대금을 소외 회사의 순자산가액에 포함하면 이 사건 주식의 1주당 가액은 3,801원이 되고"
  상급심이 수긍함: [s10] "소외 회사가 실제 수령한 손실보상금액을 소외 회사의 순자산가액에 가산한 다음 이를 기초로 이 사건 주식의 가액을 평가한 피고의 조치가 정당하다고 판단한 것은 옳고" -/
  f7 : w.supplementary = some 1368360000
  /-- [제1심 수원지방법원 2003-01-29 선고 2002구합1978 · b11] 원문: "원고 회사의 대주주인 소외"
  상급심이 수긍함: [s17] "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 되고" -/
  f8 : ∃ h, Tie.shareholder h ∈ w.tiesFromTaxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (4개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "특수관계에 있는 대주주에게" -/
  a1 : Related w
  /-- [s16] 원문: "건전한 사회통념이나 상관행에 비추어 경제적 합리성을 결한 행위" -/
  a3 : ¬ w.rational
  /-- [s10] 원문: "이를 기초로 이 사건 주식의 가액을 평가한 피고의 조치가 정당하다고 판단한 것은 옳고" -/
  a4 : w.supplementaryLawful
  /-- [제1심 수원지방법원 2003-01-29 선고 2002구합1978 · b16] 원문: "객관적인 교환가치가 적정하게 반영된 정상적인 거래의 실례가 없어"
  상급심이 수긍함: [s17] "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 되고" -/
  a5 : ∀ c, ¬ ComparableOk w c

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  refine ⟨ha.a1, ?_, ha.a3⟩
  simp only [TypeMet, hf.f3]
  refine ⟨1368360000, .supplementary 1368360000 ha.a5 (Or.inr ?_) hf.f7 ha.a4, by simp [hf.f6], ?_⟩
  · simp [AppraisalAllowed, OldDecree, hf.f4, hf.f2, hf.f5]
  · simp [GapOk, ThresholdOff, hf.f5]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .transfer
    asset := .unlistedShare
    actDate := 19990713
    price := 100000000
    supplementary := some 1368360000
    tiesFromTaxpayer := [.shareholder {}]
    supplementaryLawful := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, ⟨{}, by simp [model, World.base]⟩⟩, ⟨Or.inl ⟨.shareholder {}, by simp [model, World.base], ?_⟩, ?_, ?_, ?_⟩⟩
  · simp [TieQualifies, NotSmall, UnlistedSmallOff, Art2Off, decreeLacks, model, World.base]
  · simp [model, World.base]
  · simp [model, World.base]
  · intro c h
    simp [ComparableOk, model, World.base] at h

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2004Du6211
