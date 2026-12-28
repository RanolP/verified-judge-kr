import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 서울지방법원 1996-07-11 선고 94가합96619 (주식소유확인)

원문: precedent-kr `민사/하급심/서울지방법원_1996-07-11_94가합96619.md` (sha256 `a0bd43cc4e792fcf…`).
문장 대장: `docs/corpnull429/ledger/94가합96619.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C94GaHap96619

namespace I1

/-!
## 쟁점 94가합96619-1 — hold-out(사후 검증)

법원의 결론: 경합하는 양수인·압류채권자가 앞선다
[s31] 원문: "위 소외 2, 소외 3에게의 각 양도의 효력이 원고에게의 양도의 효력에 우선하게 되어"

**미증명** (no_facts): 경합하는 양수인이 확정일자 있는 통지를 갖춘 사실은 있으나, 원고가 갖추지 못했다고 말하는 구절이 없다. 경합하는 양수인의 통지도 "그 무렵" 도달했다고만 하여 도달일을 적지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "이중으로 양수받은" -/
  f1 : w.transferMade = some true
  /-- [s30] 원문: "적법하게 주권이 발행된 적이 없어" -/
  f2 : w.certIssued = some false
  /-- [s31] 원문: "확정일자 있는 증서인 내용증명우편으로 통지하여 그 무렵 위 통지가 소외 회사에 도달하였으므로" -/
  f3 : w.rivalPerfected = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferMade := some true
    certIssued := some false
    rivalPerfected := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 94가합96619-2 — hold-out(사후 검증)

법원의 결론: 회사에 대한 관계에서 주식 양수인이 주주다
[s34] 원문: "원고는 피고 1에게 자신이 위 이중으로 양도받은 소외 회사의 주식 1,560주의 주주임을 주장할 수 있다 할 것이다"

**미증명** (no_facts): 회사 성립일이나 신주의 납입기일을 말하는 문장이 없고, 양도가 그때부터 6월이 지난 뒤였다거나 양도 뒤 6월이 지나도록 주권이 없었다고 인정한 문장도 없다(6월 경과는 법리로만 말한다, s29). 그래서 TransferOk의 6월 요건을 적을 수 없다. 양도의 합의와 주권이 발행되지 않은 것까지만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "주식 1,259주를 원고에게 이중으로 양도하였다" -/
  f1 : w.transferMade = some true
  /-- [s30] 원문: "적법하게 주권이 발행된 적이 없어" -/
  f2 : w.certIssued = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.transferMade = some true ∧ w.certIssued = some false := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferMade := some true
    certIssued := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 94가합96619-3 — hold-out(사후 검증)

법원의 결론: 회사에 대한 관계에서 주식 양수인이 주주다
[s37] 원문: "위 주식의 소유자는 원고라 할 것이다"

**미증명** (no_facts): 회사 성립일이나 신주의 납입기일을 말하는 문장이 없고, 양도가 그때부터 6월이 지난 뒤였다거나 양도 뒤 6월이 지나도록 주권이 없었다고 인정한 문장도 없다(6월 경과는 법리로만 말한다, s29). 그래서 TransferOk의 6월 요건을 적을 수 없다. 양도의 합의와 주권이 발행되지 않은 것까지만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "원고에게 1,950주를" -/
  f1 : w.transferMade = some true
  /-- [s30] 원문: "적법하게 주권이 발행된 적이 없어" -/
  f2 : w.certIssued = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.transferMade = some true ∧ w.certIssued = some false := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferMade := some true
    certIssued := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.CorpNullity.Cases.C94GaHap96619
