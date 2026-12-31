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

법원의 결론: 금지규정에 위반했다는 것만으로는 거래계약이 무효가 되지 않는다
[s10] 원문: "이 사건 매매계약이 무효라고 판단하였으니, 이러한 원심판단에는 공인중개사법 제33조 제6호의 효력, 강행규정 등에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다"

이 판결이 스스로 세운 법리로 증명함: self_deal_regulatory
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

theorem holding (w : World) (hf : Findings w) : DealSurvives w := by
  refine ⟨?_, .selfDeal, hf.f1, rfl⟩
  simp only [Violation, hf.f1]
  exact ⟨hf.f2, Or.inl hf.f3, hf.f4⟩

#assert_no_extra_axioms holding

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
