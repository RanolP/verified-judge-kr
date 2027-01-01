import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1999-02-09 선고 98두16675 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-02-09_98두16675.md` (sha256 `f5d3ea04588f3617…`).
문장 대장: `docs/vat6/ledger/98두16675.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C98Du16675

namespace I1

/-!
## 쟁점 98두16675-1 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s10] 원문: "원심의 위와 같은 조처는 앞서 본 법리에 비추어 정당하고"

이 판결이 스스로 세운 법리로 증명함: contractor_owns_until_settled, supply_presupposes_ownership, unfinished_building_owned
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "일반업무시설" -/
  f1 : w.object = some .building
  /-- [s10] 원문: "원고는 단기금융업 등을 영위하는 법인" -/
  f2 : w.business = some .otherTaxable
  /-- [s10] 원문: "신축중인 이 사건 건물을 4:6의 비율로 공동취득하기로 하되 위 비율에 따라 권리의무를 승계하고" -/
  f3 : w.cause = some .unfinishedShare
  /-- [s10] 원문: "지급한 공사대금 2,091,760,000원은 기성고에 따른 공사대금 19,765,011,684원(22,222,860,000원×0.8894, 원 미만 버림)의 약 10%에 불과하며" -/
  f4 : w.contractPriceSettled = some false
  /-- [s10] 원문: "신축중인 건물의 소유권을 원고에게 귀속시킨다는 취지의 특약을 찾아 볼 수 없으므로" -/
  f5 : w.ownerVestingClause = some false
  /-- [s10] 원문: "1992. 12. 4. 당시 신축중인 이 사건 건물은 이미 골조 및 외벽공사가 완료되었을 뿐만 아니라 전체적으로 완성도가 88.94%에 이르렀던 사실" -/
  f6 : w.frameAndWallsDone = some true

theorem holding (w : World) (hf : Findings w) : ¬ w.ownerBySpecialReason → ¬ Supplied w := by
  exact fun hs => not_supplied_of_contractor hf.f3 ⟨hf.f4, hf.f5, hf.f6, hs⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    business := some .otherTaxable
    cause := some .unfinishedShare
    contractPriceSettled := some false
    ownerVestingClause := some false
    frameAndWallsDone := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C98Du16675
