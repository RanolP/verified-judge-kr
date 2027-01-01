import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 1991-11-26 선고 91누2731 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-11-26_91누2731.md` (sha256 `cbb2f3edd6cff2f5…`).
문장 대장: `docs/pit101/ledger/91누2731.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C91Nu2731

namespace I1

/-!
## 쟁점 91누2731-1 — hold-out(사후 검증)

법원의 결론: 부당행위계산 부인 처분이 적법하다
[s9] 원문: "부당행위계산에 해당한다고 본 원심의 판단은 정당"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "소득세법 제55조 제1항" -/
  f1 : w.basis = .art55
  /-- [s8] 원문: "1986.6.23." -/
  f2 : w.actDate = some 19860623
  /-- [s8] 원문: "금 81,600,000원에 양도한 사실" -/
  f3 : w.deal = .sale
  /-- [s8] 원문: "금 81,600,000원" -/
  f4 : w.price = 81600000
  /-- [s9] 원문: "원고의 이 사건 토지의 양도행위" -/
  f5 : w.income = .transfer
  /-- [s8] 원문: "한국감정원이 1990.11.28.자로 소급감정한 1986.6.23. 당시의 위 토지의 시가가 금 509,544,000원" -/
  f6 : w.appraisals = [509544000]
  /-- [s8] 원문: "이 사건 토지" -/
  f7 : w.asset = .realEstate

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "특수관계 있는 자인 사실" -/
  a1 : w.relatedFound
  /-- [s8] 원문: "합리적인 경제인이 취할 정상적인 거래가액이라고는 도저히 볼 수 없다" -/
  a2 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  refine ⟨?_, ha.a2⟩
  refine ⟨by simp [IncomeCovered, hf.f1, hf.f5], Or.inr (Or.inr (Or.inr ha.a1)), ?_⟩
  simp only [TypeMet, hf.f1, hf.f3]
  exact ⟨509544000, .appraisal 509544000 (by simp [hf.f6]) (by simp [hf.f7]), by rw [hf.f4]; decide, Or.inl (Or.inl hf.f1)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art55
    actDate := some 19860623
    deal := .sale
    price := 81600000
    income := .transfer
    appraisals := [509544000]
    asset := .realEstate
    relatedFound := True
    rational := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C91Nu2731
