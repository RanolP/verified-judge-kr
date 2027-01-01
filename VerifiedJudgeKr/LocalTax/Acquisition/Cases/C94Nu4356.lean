import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1995-05-12 선고 94누4356 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-05-12_94누4356.md` (sha256 `c89a93c84f77ae15…`).
문장 대장: `docs/acq7/ledger/94누4356.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C94Nu4356

namespace I1

/-!
## 쟁점 94누4356-1 — hold-out(사후 검증)

법원의 결론: 성립하지 않는다
[s12] 원문: "원심판결에는 지방세법 제105조 제6항, 제111조 제4항 등의 해석적용을 잘못한 위법이 있다"

**미증명** (other): 다툼은 증자 신주 인수가 "주주 또는 사원으로부터 취득"인지이다. fromShareholder를 거짓으로 두면 그 해석 판단이 필드에 숨고, 판결에 그 일반 법리 문장이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "신주 300,000주를 발행하여 유상증자하게 되자" -/
  f1 : w.subject = .shares
  /-- [s7] 원문: "신주 300,000주를 발행하여 유상증자하게 되자" -/
  f2 : w.date = 19870704

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .shares
    date := 19870704 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 94누4356-2 — hold-out(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s11] 원문: "경우에 해당한다고 할 것이나"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "소외 3으로부터 소외 회사의 주식 4,000주를 취득한 것은" -/
  f1 : w.subject = .shares
  /-- [s11] 원문: "1989.10.17. 소외 3으로부터 소외 회사의 주식 4,000주를 취득한 것" -/
  f2 : w.sharesAcquired
  /-- [s11] 원문: "소외 3으로부터 소외 회사의 주식 4,000주를 취득한 것" -/
  f3 : w.fromShareholder
  /-- [s11] 원문: "1989.10.17." -/
  f4 : w.date = 19891017
  /-- [s10] 원문: "87.1%에 이르러" -/
  f5 : w.ratioBefore = 8710
  /-- [s10] 원문: "87.1%에 이르러 과점주주가 되었으므로" -/
  f6 : w.priorMax = 8710
  /-- [s10] 원문: "88.28%로 상향되었으므로" -/
  f7 : w.ratioAfter = 8828

theorem holding (w : World) (hf : Findings w) : ShareEvent w := by
  simp [Liable, PropertyLiable, BuildingLiable, RedevelopmentLiable, ShareLiable, ShareEvent, CategoryLiable, TrustorLiable, Majority, Increased, SourceOk, IncorporationExcluded, CountedProperty, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, hf.f1, hf.f2, hf.f3, hf.f4, hf.f5, hf.f6, hf.f7]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .shares
    sharesAcquired := True
    fromShareholder := True
    date := 19891017
    ratioBefore := 8710
    priorMax := 8710
    ratioAfter := 8828 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Acquisition.Cases.C94Nu4356
