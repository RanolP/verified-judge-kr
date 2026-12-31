import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1991-03-12 선고 90누7104 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-03-12_90누7104.md` (sha256 `25d5699aab49bd9a…`).
문장 대장: `docs/vat6/ledger/90누7104.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C90Nu7104

namespace I1

/-!
## 쟁점 90누7104-1 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s8] 원문: "부가가치세의 과세대상이 되는 부동산매매업자라고 할 수는 없다"

**미증명** (rule_conflict): 다툼은 부동산매매업자의 공급인지이고 법원은 매매업자가 아니라는 이유로 과세를 위법하다고 했다. 인정사실(임대업에 쓰던 점포의 양도)에 규칙을 적용하면 Supplied가 성립해 결론과 맞선다. 임대업에 제공한 자산의 양도라는 점은 이 사건에서 판단되지 않았다(89누7351은 원심이 판단하지 않았다고 파기했다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "분양목적으로 아파트 및 점포용건물 1동을 신축하고" -/
  f1 : w.object = some .building
  /-- [s8] 원문: "그 가운데 2개 점포를 임차인인" -/
  f2 : w.cause = some .transfer
  /-- [s8] 원문: "미분양점포를 타에 임대하여 오다가" -/
  f3 : w.business = some .rental
  /-- [s8] 원문: "미분양점포를 타에 임대하여 오다가" -/
  f4 : w.usedInBusiness = some true
  /-- [s8] 원문: "2개 점포를 임차인인 소외" -/
  f5 : w.actor = some .supplier

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    cause := some .transfer
    business := some .rental
    usedInBusiness := some true
    actor := some .supplier }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 90누7104-2 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s9] 원문: "사업폐지시 잔존재화의 자가공급으로 의제할 수는 없는 것이다"

**미증명** (rule_gap): 건설업 등록을 말소했어도 임대업을 계속하므로 폐업이 아니라는 판단이 곧 결론이다. 업종 일부 폐지가 폐업인지 정하는 규칙이 없고, closedOn을 비우는 것을 그 판단의 대용으로 쓰지 않는다. 2027-01 규칙 추가에서 증명했다가 검토에서 내렸다: 목표(NoClosure)가 임대업을 계속한 사실과 closedOn = none을 그대로 되풀이했고, closedOn = none은 판결문의 침묵에서 온 것이었다. 일부 사업의 폐지는 폐업이 아니라는 법리(2010두29192)는 있으나, 그것으로 ¬ ClosureSupply를 끌어내려면 closedOn의 뜻을 고쳐야 한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "분양목적으로 아파트 및 점포용건물 1동을 신축하고" -/
  f1 : w.object = some .building
  /-- [s9] 원문: "부동산임대업을 계속 영위하는" -/
  f2 : w.business = some .rental

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    business := some .rental }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Supply.Cases.C90Nu7104
