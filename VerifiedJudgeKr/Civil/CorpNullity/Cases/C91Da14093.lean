import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 1991-08-13 선고 91다14093 (주주총회및이사회결의부존재확인)

원문: precedent-kr `민사/대법원/대법원_1991-08-13_91다14093.md` (sha256 `9d49d83d3e9dc0d9…`).
문장 대장: `docs/corpnull429/ledger/91다14093.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C91Da14093

namespace I1

/-!
## 쟁점 91다14093-1 — 검증용(사후 검증)

법원의 결론: 주권발행 전 주식 양도가 회사에 효력이 있다
[s11] 원문: "이 사건 주식을 최종적으로 양수한 원고는 피고 회사에 대하여 위 주식양도가 적법하게 이루어졌음을 주장할 수 있다"

**미증명** (no_facts): 양도한 날을 말하는 구절이 없어, 6월 경과 단서의 시행(1984. 9. 1.) 뒤의 양도인지 또는 그때까지 주권이 발행되지 않았는지를 전제로 적을 수 없다(부칙 제6조의 한계, 87다카2316). 주권 미발행과 6월 경과 뒤의 양도라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "주권발행 전의 판시 주식에 대하여" -/
  f1 : w.certIssued = some false
  /-- [s11] 원문: "이 사건 주식양도가 피고 회사의 설립 후 6개월이 경과된 이후에 이루어진 이상" -/
  f2 : w.sixPassed = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.certIssued = some false ∧ AfterSix w := by
  exact ⟨hf.f1, Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    certIssued := some false
    sixPassed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 91다14093-2 — 검증용(사후 검증)

법원의 결론: 회사에 대한 관계에서 주식 양수인이 주주다
[s11] 원문: "원고는 피고 회사의 총주식 50,000주 중 25,210주를 보유하고 있는 주주라 할 것이므로"

**미증명** (no_facts): 순환: 원고 앞으로 주식 양도가 실제로 있었는지가 상고이유(채증법칙 위반)로 다툰 점이고, 판결문은 양도가 모두 사실에 맞게 이루어졌다는 원심의 판단이 정당하다고만 했다(s8). transferMade를 전제로 받으면 다툰 결론을 받는 것이 된다. 양도가 있었다면 제335조의 제한에 걸리지 않는다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "주권발행 전의 판시 주식에 대하여" -/
  f1 : w.certIssued = some false
  /-- [s11] 원문: "이 사건 주식양도가 피고 회사의 설립 후 6개월이 경과된 이후에 이루어진 이상" -/
  f2 : w.sixPassed = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.certIssued = some false ∧ AfterSix w := by
  exact ⟨hf.f1, Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    certIssued := some false
    sixPassed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 91다14093-3 — 검증용(사후 검증)

법원의 결론: 회사에 대하여 주주권을 행사할 수 있다
[s11] 원문: "그 후 원고 및 주주인 위 소외 3, 소외 4 등에게 주주총회소집통지를 하지 아니한 채 개최된 이 사건 임시주주총회 및 이사회는 모두 그 성립과정에 현저한 하자가 있어"

**미증명** (no_facts): 원고가 주주명부에 적혀 있었는지, 명의개서를 청구했다가 거절당했는지를 판결문이 말하지 않는다. 법원은 명의개서를 따지지 않고 양도의 효력과 회사가 양도사실을 알고 있었다는 점만으로 원고를 소집통지를 받을 주주로 보았다. 원고의 명의개서가 없었다면 주주명부에 적힌 사람만 주주권을 행사할 수 있다는 규칙(2017년 전원합의체)과 반대 결론이 되지만, 명의개서가 없었다는 인정이 없어 rule_conflict로 단정하지 않았다.
-/

end I3

end VJK.Civil.CorpNullity.Cases.C91Da14093
