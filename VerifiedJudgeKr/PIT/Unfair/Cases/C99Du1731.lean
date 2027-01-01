import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 2001-06-15 선고 99두1731 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-06-15_99두1731.md` (sha256 `3bb0c29d61a54d1a…`).
문장 대장: `docs/pit101/ledger/99두1731.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C99Du1731

namespace I1

/-!
## 쟁점 99두1731-1 — 보정용

법원의 결론: 부당행위계산 부인 처분이 적법하다
[s21] 원문: "감정가격을 이 사건 각 부동산의 시가로 보아 저가양도 인정의 기준으로 삼은 조치는 정당"

이 판결이 스스로 세운 법리로 증명함: appraisal_market, no_purpose_needed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1989. 12. 30. 법률 제4163호로 개정되기 전의 것) 제55조 제1항" -/
  f1 : w.basis = .art55
  /-- [s8] 원문: "1989. 4. 22." -/
  f2 : w.actDate = some 19890422
  /-- [s8] 원문: "별지 매매내역표 기재 각 금액에 매매하되" -/
  f3 : w.deal = .sale
  /-- [s8] 원문: "양도소득세를 자진납부" -/
  f4 : w.income = .transfer
  /-- [s16] 원문: "명의수탁자들의 명의로 정인산업의 전체 발행주식 32,000주의 56.38%인 18,043주를 보유" -/
  f5 : w.taxpayerHolds = true
  /-- [s16] 원문: "56.38%인 18,043주" -/
  f6 : w.groupBp = some 5638
  /-- [s11] 원문: "감정가액의 51%에 불과함" -/
  f7 : w.price = 51
  /-- [s11] 원문: "감정가액의 51%" -/
  f8 : w.appraisals = [100]
  /-- [s19] 원문: "이 사건 각 부동산" -/
  f9 : w.asset = .realEstate

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "합리적인 경제인이 취할 정상적인 거래 가액이라고는 도저히 볼 수 없어" -/
  a1 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  refine ⟨?_, ha.a1⟩
  refine ⟨by simp [IncomeCovered, hf.f1, hf.f4], Or.inr (Or.inr (Or.inl (Or.inr ⟨hf.f5, ?_⟩))), ?_⟩
  · rw [hf.f6]
    exact Or.inl (by decide)
  · simp only [TypeMet, hf.f1, hf.f3]
    exact ⟨100, .appraisal 100 (by simp [hf.f8]) (by simp [hf.f9]), by rw [hf.f7]; decide, Or.inl (Or.inl hf.f1)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art55
    actDate := some 19890422
    deal := .sale
    income := .transfer
    taxpayerHolds := true
    groupBp := some 5638
    price := 51
    appraisals := [100]
    asset := .realEstate
    rational := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C99Du1731
