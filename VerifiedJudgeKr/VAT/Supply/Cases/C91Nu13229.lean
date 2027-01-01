import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1992-08-14 선고 91누13229 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-08-14_91누13229.md` (sha256 `99e9438e9cbc4b26…`).
문장 대장: `docs/vat6/ledger/91누13229.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C91Nu13229

namespace I2

/-!
## 쟁점 91누13229-2 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s16] 원문: "이 사건 선박이 면세사업에 전용된 것은 아니어서"

**미증명** (vocab_gap): 선박을 자기 과세사업(통조림 제조·판매)의 원료 획득 수단으로 쓴 것을 나타내는 용도 값이 없고, 그 사용이 과세사업용인지 면세사업 전용인지가 바로 다툼이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 선박" -/
  f1 : w.object = some .movable

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .movable }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 91누13229-3 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s17] 원문: "그 반출 자체가 재화의 공급으로 되는 것은 아니고"

이 판결이 스스로 세운 법리로 증명함: inter_site_not_supply
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "참치의 일부를 자신의 울산공장으로 반출하여 통조림제조의 원료로 소비" -/
  f1 : w.use = some .otherSiteMaterial
  /-- [s16] 원문: "참치의 일부를 자신의 울산공장으로 반출" -/
  f2 : w.object = some .movable
  /-- [s16] 원문: "이 사건 선박을 이용하여 잡은 참치의 일부를 자신의 울산공장으로 반출" -/
  f3 : w.cause = some .interSite

theorem holding (w : World) (hf : Findings w) : ¬ Supplied w ∧ ¬ SelfSupply w := by
  refine ⟨not_supplied_of_cause hf.f3 id, ?_⟩
  simp [SelfSupply, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    use := some .otherSiteMaterial
    object := some .movable
    cause := some .interSite }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.VAT.Supply.Cases.C91Nu13229
