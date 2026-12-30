import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 서울고등법원 1985-01-15 선고 84나3320 (공사비청구사건)

원문: precedent-kr `민사/하급심/서울고등법원_1985-01-15_84나3320.md` (sha256 `a6c66287d136d329…`).
문장 대장: `docs/sale573/ledger/84나3320.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C84Na3320

namespace I1

/-!
## 쟁점 84나3320-1 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s22] 원문: "원고는 하자보수청구에 관한 제척기간이 경과되었으므로 피고는 이에 갈음 하는 손해배상청구도 할 수 없다고 주장하나 이유없는 주장이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "피고의 원고에 대한 위 건물하자보수에 갈음하는 손해배상채권과" -/
  f1 : w.basis = some .work
  /-- [s19] 원문: "이 사건 건물의 신축공사를 공사대금 2,280만원(평당 금 384,680원)에 도급받아" -/
  f2 : w.workKind = some .structure_
  /-- [s19] 원문: "연와조 스라브 기와즙인 이 사건 건물" -/
  f3 : w.material = some .brick
  /-- [s19] 원문: "1981. 11. 4. 준공검사를 마친 뒤 건축주인 피고에게 위 신축건물을 인도하여" -/
  f4 : w.delivered.notBefore = some 19811104
  /-- [s19] 원문: "피고의 원고에 대한 1984. 11. 9.자 항소장 송달로서 서로 상계적상에 있는 원고의 피고에 대한 위 전세금 반환채권을 피고의 원고에 대한 위 건물하자보수에 갈음하는 손해배상채권과 대등액에서 상계한다는 의사표시를 한 것임이 기록상 명백하다" -/
  f5 : w.sued.by_ = some 19850115
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.destroyed = none

theorem holding (w : World) (hf : Findings w) : Timely w := by
  refine ⟨fun _ => Or.inr hf.f6, 19811104, 19850115, 120, ?_, by decide, Or.inr hf.f5, ?_, by decide⟩
  · simp [StartFrom, hf.f1, hf.f4]
  · exact atLeast120_of_durable w hf.f1 hf.f2 (Or.inl ⟨.brick, hf.f3, by simp⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .work
    workKind := some .structure_
    material := some .brick
    delivered := ⟨some 19811104, none⟩
    sued := ⟨none, some 19850115⟩ }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C84Na3320
