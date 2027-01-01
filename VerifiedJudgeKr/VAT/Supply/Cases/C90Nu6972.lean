import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1991-03-12 선고 90누6972 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-03-12_90누6972.md` (sha256 `01d22bdbeb7a3c9a…`).
문장 대장: `docs/vat6/ledger/90누6972.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C90Nu6972

namespace I2

/-!
## 쟁점 90누6972-2 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s15] 원문: "원심이 재화의 공급으로 본 것은 잘못이라고 하겠으나"

이 판결이 스스로 세운 법리로 증명함: public_facility_vesting
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "놀이동산을 준공하여" -/
  f1 : w.object = some .building
  /-- [s9] 원문: "1989.3. 서울특별시에 기부채납하였고" -/
  f2 : w.cause = some .donation
  /-- [s9] 원문: "1989.3. 서울특별시에 기부채납하였고" -/
  f3 : 19890301 ≤ w.date ∧ w.date ≤ 19890331
  /-- [s14] 원문: "도시계획법 제24조 제1항에 의하여 도시계획사업시행자로서 설치한" -/
  f4 : w.publicProject = some .urbanPlan
  /-- [s14] 원문: "도시계획사업시행자로서 설치한 공공시설임이 기록상 명백하므로" -/
  f5 : w.newPublicFacility = some true

theorem holding (w : World) (hf : Findings w) : ¬ Supplied w := by
  exact not_supplied_of_vested hf.f2 ⟨hf.f5, Or.inl ⟨hf.f4, Nat.le_trans (by decide) hf.f3.1, Nat.lt_of_le_of_lt hf.f3.2 (by decide)⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    cause := some .donation
    date := 19890315
    publicProject := some .urbanPlan
    newPublicFacility := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Supply.Cases.C90Nu6972
