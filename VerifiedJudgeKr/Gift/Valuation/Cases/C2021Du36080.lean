import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2024-05-09 선고 2021두36080 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2024-05-09_2021두36080.md` (sha256 `f66b1bc2a0c27210…`).
문장 대장: `docs/inh60/ledger/2021두36080.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2021Du36080

namespace I2

/-!
## 쟁점 2021두36080-2 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s33] 원문: "원심의 이러한 판단은 정당하고, 거기에 상고이유 주장과 같이 상속재산 평가방법에 관한 법리를 오해한 잘못이 없다"

**미증명** (no_facts): 판결문은 '비상장주식으로서 시가를 산정하기 어려운 경우에 해당한다'는 원심의 결론(s30)만 적고, 어떤 가액 자료가 있었고 왜 시가가 아닌지(sound·stable 등)에 관한 사실·판단 구절이 없다. 그 구절은 HardToAssess w 그대로여서 판단 전제로 받으면 결론을 전제로 받는 순환이 된다. 보충적 평가방법의 산식을 법령대로 적용했다는 구절(suppApplied)도 없다(1주당 631,970원으로 평가했다는 처분 내용만 있다, s20).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2016. 12. 20. 법률 제14388호로 개정되기 전의 것) 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s12] 원문: "상속개시 당시 피상속인은" -/
  f2 : w.cause = .inheritance
  /-- [s10] 원문: "2015. 3. 23. 사망하였다" -/
  f3 : w.baseDate = 20150323
  /-- [s30] 원문: "이 사건 ○○○ 주식은 비상장주식으로서" -/
  f4 : w.asset = .unlistedShare
  /-- [s30] 원문: "피고가 구 상증세법 제63조 제1항 제1호 (다)목에 따른 비상장주식의 보충적 평가방법을 적용하여 그 가액을 평가한" -/
  f5 : w.method = .supplementary

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.method = .supplementary ∧ ¬ DeemedMarket w := by
  refine ⟨hf.f5, ?_⟩
  intro ⟨_, h⟩
  rw [hf.f4] at h
  cases h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .inheritance
    baseDate := 20150323
    asset := .unlistedShare
    method := .supplementary }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2021두36080-3 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s33] 원문: "원심의 이러한 판단은 정당하고, 거기에 상고이유 주장과 같이 상속재산 평가방법에 관한 법리를 오해한 잘못이 없다"

**미증명** (rule_gap): 쟁점은 △△△ 주식가액을 평가할 때 연대보증채무를 부채로 반영해 순자산가액에서 뺄 수 있는지(s31)다. 순자산가액의 부채 범위(시행령 제54조·제55조)는 규칙으로 옮겨져 있지 않고 suppApplied 하나로만 받는데, 법원이 수긍한 것은 그 가운데 부채 한 항목뿐이어서 산식 전체를 법령대로 적용했다는 판단 구절이 없다. △△△ 주식이 비상장주식이라거나 보충적 평가방법으로 평가했다거나 시가를 산정하기 어렵다는 구절도 없다(1주당 1,360원으로 평가했다는 처분 내용만 있다, s20).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2016. 12. 20. 법률 제14388호로 개정되기 전의 것) 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s12] 원문: "상속개시 당시 피상속인은" -/
  f2 : w.cause = .inheritance
  /-- [s10] 원문: "2015. 3. 23. 사망하였다" -/
  f3 : w.baseDate = 20150323

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .inheritance
    baseDate := 20150323 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.Valuation.Cases.C2021Du36080
