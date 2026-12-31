import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1999-05-14 선고 97누12082 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-05-14_97누12082.md` (sha256 `36171ac5a87b2ae3…`).
문장 대장: `docs/vat6/ledger/97누12082.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C97Nu12082

namespace I1

/-!
## 쟁점 97누12082-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s11] 원문: "원심의 이러한 판단은 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 다툼은 동업 해체에 따른 분할 이전이 사업의 양도인지다. 업종은 같지만 공동사업체가 구분된 사업단위 없이 해체된 것이라 동일성이 없다는 판단을 끌어내는 조문·일반 법리가 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "그 지상에 건물을 신축하여 분양하는 사업" -/
  f1 : w.object = some .building
  /-- [s10] 원문: "사업종목을 부동산매매로 하는" -/
  f2 : w.business = some .realEstateDealing
  /-- [s10] 원문: "각자 종전과 동일한 종목의 단독사업을 영위" -/
  f3 : w.transfereeSameBusiness = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    business := some .realEstateDealing
    transfereeSameBusiness := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 97누12082-2 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s13] 원문: "이는 재화의 공급에 해당한다고 판단하고"

**미증명** (rule_gap): 공유물분할 자체는 공급이 아니고 실질이 출자지분의 현물반환이면 공급이라는 판단이다. 현물반환을 뜻하는 원인 값과 규칙이 없고, 실질 판단이 곧 결론이다. 2027-01 규칙 추가에서 증명했다가 검토에서 내렸다: 현물반환의 공급을 말하는 문장이 이 판결(s13)과 97누6100(s8)의 사건 적용 문장뿐이다. 2004두534는 처음부터 분양 대상이 아니던 부분을 동업자에게 넘긴 것은 공급이 아니라고 하므로, '공동사업의 재화를 나누면 공급'이라는 규칙은 근거보다 넓고 어느 쪽인지가 곧 다툰 판단이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "그 지상에 건물을 신축하여 분양하는 사업" -/
  f1 : w.object = some .building
  /-- [s10] 원문: "사업종목을 부동산매매로 하는" -/
  f2 : w.business = some .realEstateDealing

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    business := some .realEstateDealing }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Supply.Cases.C97Nu12082
