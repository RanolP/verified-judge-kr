import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2004-12-10 선고 2004두10593 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-12-10_2004두10593.md` (sha256 `0dc4aceb1f8a9fff…`).
문장 대장: `docs/vat6/ledger/2004두10593.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2004Du10593

namespace I1

/-!
## 쟁점 2004두10593-1 — 보정용

법원의 결론: 과세되는 재화의 공급이다
[s9] 원문: "사업의 동일성이 유지되는 영업의 포괄적 양도가 아닌 재화의 공급에 해당한다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "여관건물을 신축하여 일반과세자로 등록한 후 ‘○○○모텔’이라는 상호로 숙박업소를 경영하다가" -/
  f1 : w.business = some .lodging
  /-- [s9] 원문: "위 부동산 및 ○○○모텔 내의 집기, 비품 등 일체의 시설" -/
  f2 : w.object = some .realEstate
  /-- [s9] 원문: "‘○○○모텔’이라는 상호로 숙박업소를 경영" -/
  f3 : w.usedInBusiness = some true
  /-- [s9] 원문: "일체의 시설을 소외인에게 양도한" -/
  f4 : w.cause = some .transfer
  /-- [s9] 원문: "위 부동산 및 ○○○모텔 내의 집기, 비품 등 일체의 시설을 소외인에게 양도한" -/
  f5 : w.actor = some .supplier
  /-- [s9] 원문: "2002. 5. 10. 위 부동산" -/
  f6 : w.date = 20020510
  /-- [s9] 원문: "소외인은 2002. 5. 11. 간이과세자로 숙박업 사업자등록을 하고" -/
  f7 : w.transfereeSimplified = some true

theorem holding (w : World) (hf : Findings w) : Supplied w ∧ NotBusinessTransfer w := by
  refine ⟨⟨by simp [Goods, hf.f2], Or.inl ⟨⟨_, hf.f1⟩, hf.f3⟩, hf.f5, _, hf.f4, trivial⟩, Or.inl ⟨by simp [hf.f6], by simp [hf.f6], hf.f7⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    business := some .lodging
    object := some .realEstate
    usedInBusiness := some true
    cause := some .transfer
    actor := some .supplier
    date := 20020510
    transfereeSimplified := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C2004Du10593
