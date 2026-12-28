import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2017-02-03 선고 2016다259677 (계약금반환)

원문: precedent-kr `민사/대법원/대법원_2017-02-03_2016다259677.md` (sha256 `579ae2bcbeabbc2f…`).
문장 대장: `docs/broker33/ledger/2016다259677.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2016Da259677

namespace I1

/-!
## 쟁점 2016다259677-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "위 규정은 강행규정이 아니라 단속규정이라고 보아야 한다"

**미증명** (rule_gap): 직접 거래 금지 규정이 단속규정이어서 이를 위반한 매매계약도 무효가 아니라는 법리가 규칙에 없다. 결론 분류에도 거래계약의 효력에 관한 것이 없다. 직접 거래에 해당한다는 부분만 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "공인중개사법 제33조 제6호의 규정이 강행규정이라고 보아 이를 위반하여" -/
  f1 : w.charge = some .selfDeal
  /-- [s10] 원문: "중개의뢰인인 원고와 공인중개사인 피고 사이에 체결한 이 사건 매매계약" -/
  f2 : w.isBrokerEtc = some true
  /-- [s10] 원문: "중개의뢰인인 원고와 공인중개사인 피고 사이에" -/
  f3 : w.requested = some true
  /-- [s10] 원문: "공인중개사인 피고 사이에 체결한 이 사건 매매계약" -/
  f4 : w.dealRole = some .principal

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Violation w ∧ w.dealRole = some .principal := by
  refine ⟨?_, hf.f4⟩
  simp only [Violation, hf.f1]
  exact ⟨hf.f2, hf.f3, Or.inl hf.f4⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := some .selfDeal
    isBrokerEtc := some true
    requested := some true
    dealRole := some .principal }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2016Da259677
