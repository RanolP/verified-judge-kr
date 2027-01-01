import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 2024-10-31 선고 2022두65160 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2024-10-31_2022두65160.md` (sha256 `100a5adbf98d03ea…`).
문장 대장: `docs/adm19/ledger/2022두65160.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C2022Du65160

namespace I1

/-!
## 쟁점 2022두65160-1 — 검증용(사후 검증)

법원의 결론: 대상이 될 수 없어 소가 부적법하다
[s13] 원문: "이 부분 소가 제소기간 경과 또는 소의 이익이 없어 부적법하다고 판단한 원심의 결론은 정당하다"

**미증명** (no_facts): 2003년 제2기~2004년 제1기, 2005년 제2기~2007년 제2기 부분은 "제소기간 경과 또는 소의 이익"을 선택적으로 든 원심 결론의 수긍뿐이다(s11, s13). 빠진 사실: 과세기간별로 그 경정이 전체 감액인지, 원고가 증액 항목만 다투는지, 제소기간의 기산·제소일. 어느 이유인지 특정되지 않는다.
-/

end I1

namespace I2

/-!
## 쟁점 2022두65160-2 — 검증용(사후 검증)

법원의 결론: 그 행위(부분)는 항고소송의 대상이 된다
[s23] 원문: "증액경정결정에 해당하는 같은 기간의 이 사건 후속 처분만이 항고소송의 심판대상이 된다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "같은 기간의 이 사건 후속 처분" -/
  f1 : w.act = some (.determination .second)
  /-- [s25] 원문: "당초 처분 액수를 초과하여 증액된 부분" -/
  f2 : w.secondRaises = some true

theorem holding (w : World) (hf : Findings w) : Reviewable w ∧ Barred { w with act := some (.determination .first) } := by
  exact ⟨.increase hf.f1 (.stated hf.f2), .absorbed rfl (.stated hf.f2)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some (.determination .second)
    secondRaises := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2022두65160-3 — 검증용(사후 검증)

법원의 결론: 대상이 될 수 없어 소가 부적법하다
[s29] 원문: "이 부분 소를 부적법하다고 판단한 원심의 결론은 정당하고"

이 판결이 스스로 세운 법리로 증명함: raised_item
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "감액경정결정 중" -/
  f1 : w.act = some (.determination .second)
  /-- [s23] 원문: "감액경정결정" -/
  f2 : w.secondForm = some .correction
  /-- [s23] 원문: "원고에게 유리한 감액경정결정" -/
  f3 : w.secondLowers = some true
  /-- [s29] 원문: "일부 증액된 부분만을 분리하여 다투는 것" -/
  f4 : w.onlyRaisedItem = some true
  /-- [s23] 원문: "2005년 제1기 부가가치세에 관한 이 사건 경정처분" -/
  f5 : w.tax = some .vat

theorem holding (w : World) (hf : Findings w) : Barred w := by
  exact .raisedItemOfDecrease .vat hf.f5 rfl hf.f1 hf.f2 (.stated hf.f3) hf.f4

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some (.determination .second)
    secondForm := some .correction
    secondLowers := some true
    onlyRaisedItem := some true
    tax := some .vat }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Admin.TaxAction.Ledger.Cases.C2022Du65160
