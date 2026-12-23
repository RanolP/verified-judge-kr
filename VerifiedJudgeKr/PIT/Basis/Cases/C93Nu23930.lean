import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1994-05-10 선고 93누23930 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-05-10_93누23930.md` (sha256 `f706a67cccf39cfc…`).
문장 대장: `docs/pit96/ledger/93누23930.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C93Nu23930

namespace I1

/-!
## 쟁점 93누23930-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s10] 원문: "피고가 위와 같은 방식에 의하여 실지양도가액을 산정한 것은 앞에서 본 실지거래가액 인정에 관한 법리에 비추어 허용될 수 없는 것이므로, 같은 취지의 원심은 옳고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "실지거래가액에 의하여 양도차익을 산출하기로 하고 취득가액은 부동산매매갱개계약서상의 금액으로 하고, 양도가액은 원고가 이를 제대로 밝히지 아니하자 원고 등에 대한 당시의 금융계좌를 추적하여 원고의 계좌에 입금된 금 495,000,000원 및 공유자인 위 소외인의 계좌에 입금된 금 412,290,000원이 양도대가로 지급된 것으로 판단하고 원고와 위 소외인의 지분은 평등한 것으로 보아 위 금액을 2등분한 금 453,645,000원을 실지양도가액으로 삼아 양도차익을 산출하여 이 사건 부과처분을 하였고" -/
  f1 : w.assessed = .actual
  /-- [s9] 원문: "그 거시증거만으로는 이 사건 토지의 실지양도가액을 확인하기에는 부족하고 달리 이를 확인하기에 족한 증거가 없다 하여" -/
  f2 : w.transferPrice = none
  /-- [s9] 원문: "원심이 인정한 실지취득가액을 기초로 하여" -/
  f3 : ∃ a, w.acqPrice = some a
  /-- [s9] 원문: "이 사건 토지를 취득한 것" -/
  f4 : w.asset = .realty
  /-- [m1] 원문: "구 소득세법 (1990.12.31. 법률 제4281호로 개정되기 전의 것) 제23조 제4항" -/
  f5 : w.lawBefore = some 4281
  /-- [m1] 원문: "같은법시행령 제170조 제4항 제1호(1989.8.1. 대통령령 제12767호로 삭제)" -/
  f6 : w.decreeBefore = some 12767
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.transferDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.assessDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.lawAsOf = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "그 거시증거만으로는 이 사건 토지의 실지양도가액을 확인하기에는 부족하고 달리 이를 확인하기에 족한 증거가 없다 하여" -/
  a1 : ¬ w.filingConfirmed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Unlawful w := by
  simp only [Unlawful, hf.f1]
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f7, hf.f5], by simp [LawLacks, Lacks, hf.f7, hf.f5], Or.inl hf.f4⟩
  have hB : EraB w := ⟨hS, by simp [Dec1996Off, Lacks, hf.f8, hf.f6]⟩
  have hD : ¬ EraD w := by
    intro h
    have h2 := h.2
    simp [LawHas, Has, hf.f7, hf.f5, hf.f9] at h2
  exact Or.inr ⟨hS, not_filing_of_not_confirmed w hD ha.a1, Or.inl (not_deal_of_unclear w hB (Or.inl hf.f2))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := .actual
    acqPrice := some 1
    lawBefore := some 4281
    decreeBefore := some 12767 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, ⟨1, rfl⟩, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨fun h => h⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 93누23930-2 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s10] 원문: "같은 취지의 원심은 옳고, 기록을 살펴보아도 거기에 소론이 지적하는 심리미진이나 채증법칙을 어긴 위법은 없다"

**미증명** (vocab_gap): 이 쟁점의 결론은 '취득가액 쪽은 실지취득가액에 의한다(양도가액은 환산가액)'는 원심의 산정이 유지되었다는 것인데, 규칙의 결론은 과세관청이 쓴 기준 전체(w.assessed)에 관한 것이어서 한쪽 가액의 기준만 받아들였다는 결론을 적을 어휘가 없다. 과세관청이 쓴 기준(양쪽 실지거래가액)은 쟁점 1에서 Unlawful w다. 법원이 받아들인 혼합 산정(MixedOk w)도, 취득이 법인과의 거래라는 점이 과세관청이 본 내용('피고는 … 법인과의 거래라고 하여')으로만 적혀 있어 거래 유형(DealKind.public)을 세울 수 없다. 취득가액 부분은 상고이유도 아니었다. 한쪽만 확인된다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "실지거래가액에 의하여 양도차익을 산출하기로 하고 취득가액은 부동산매매갱개계약서상의 금액으로 하고, 양도가액은 원고가 이를 제대로 밝히지 아니하자 원고 등에 대한 당시의 금융계좌를 추적하여 원고의 계좌에 입금된 금 495,000,000원 및 공유자인 위 소외인의 계좌에 입금된 금 412,290,000원이 양도대가로 지급된 것으로 판단하고 원고와 위 소외인의 지분은 평등한 것으로 보아 위 금액을 2등분한 금 453,645,000원을 실지양도가액으로 삼아 양도차익을 산출하여 이 사건 부과처분을 하였고" -/
  f1 : w.assessed = .actual
  /-- [s9] 원문: "그 거시증거만으로는 이 사건 토지의 실지양도가액을 확인하기에는 부족하고 달리 이를 확인하기에 족한 증거가 없다 하여" -/
  f2 : w.transferPrice = none
  /-- [s9] 원문: "원심이 인정한 실지취득가액을 기초로 하여" -/
  f3 : ∃ a, w.acqPrice = some a
  /-- [s9] 원문: "이 사건 토지를 취득한 것" -/
  f4 : w.asset = .realty
  /-- [m1] 원문: "구 소득세법 (1990.12.31. 법률 제4281호로 개정되기 전의 것) 제23조 제4항" -/
  f5 : w.lawBefore = some 4281
  /-- [m1] 원문: "같은법시행령 제170조 제4항 제1호(1989.8.1. 대통령령 제12767호로 삭제)" -/
  f6 : w.decreeBefore = some 12767
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.transferDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.assessDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.lawAsOf = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OneSideFound w := by
  exact Or.inr ⟨hf.f2, hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := .actual
    acqPrice := some 1
    lawBefore := some 4281
    decreeBefore := some 12767 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, ⟨1, rfl⟩, rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Basis.Cases.C93Nu23930
