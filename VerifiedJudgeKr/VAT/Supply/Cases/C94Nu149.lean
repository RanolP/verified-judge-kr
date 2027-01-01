import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1995-06-30 선고 94누149 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-06-30_94누149.md` (sha256 `51c6de14bf542398…`).
문장 대장: `docs/vat6/ledger/94누149.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C94Nu149

namespace I3

/-!
## 쟁점 94누149-3 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s29] 원문: "재화의 공급으로 보는 것이므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "비철금속 제조 및 가공업 등을 영위하는 정리회사" -/
  f1 : w.business = some .manufacture
  /-- [s27] 원문: "그 사업과 관련하여 매입한 원자재(알류미늄괴)를 사용하여 생산한" -/
  f2 : w.usedInBusiness = some true
  /-- [s27] 원문: "알루미늄 창틀" -/
  f3 : w.object = some .movable
  /-- [s27] 원문: "면세사업인 국민주택건설 용역에 속하는 창호공사에 직접 사용" -/
  f4 : w.use = some .exemptBusiness
  /-- [s27] 원문: "건축자재(알루미늄 창틀 금 972,466,809원 상당)를 면세사업인 국민주택건설 용역에 속하는 창호공사에 직접 사용한데 대하여" -/
  f5 : w.date ≤ 19950630

theorem holding (w : World) (hf : Findings w) : SelfSupply w := by
  exact ⟨⟨⟨_, hf.f1⟩, hf.f2⟩, Or.inl ⟨hf.f4, fun h => by simp [NoConversion, IsBuilding, hf.f3] at h, fun h => absurd (Nat.le_trans h hf.f5) (by decide)⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    business := some .manufacture
    usedInBusiness := some true
    object := some .movable
    use := some .exemptBusiness }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.VAT.Supply.Cases.C94Nu149
