import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2008-10-09 선고 2008도6944 (변호사법위반)

원문: precedent-kr `형사/대법원/대법원_2008-10-09_2008도6944.md` (sha256 `b8648e593b8be0cb…`).
원심: 의정부지방법원 2008-07-11 선고 2008노652, precedent-kr `형사/하급심/의정부지방법원_2008-07-11_2008노652.md` (sha256 `0058b37b3dbf4953…`).
문장 대장: `docs/confisc48/ledger/2008도6944.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2008Do6944

namespace I1

/-!
## 쟁점 2008도6944-1 — 검증용(사후 검증)

법원의 결론: 가액 산정의 시점이 옳다
[s11] 원문: "추징액의 산정기준시기, 추징액의 산정방법에 관한 법리를 오해한 위법 등이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "변호사법 제116조" -/
  f1 : w.basis = .attorney116
  /-- [s9] 원문: "피고인이 판시 변호사법 위반의 범행을 저질렀음을 인정할 수 있으므로" -/
  f2 : w.crimeFact = some .convicted
  /-- [원심 의정부지방법원 2008-07-11 선고 2008노652 · a18] 원문: "원심이 판결 선고시를 기준으로 추징가액을 산정한 것"
  상급심이 수긍함: [s11] "원심이 피고인에 대하여 판시 금원의 추징을 명한 제1심판결을 그대로 유지한 조치는 정당하고" -/
  f3 : w.valuedAt = some .ruling

theorem holding (w : World) (hf : Findings w) : ¬ w.timeSpecial → TimeRight w := by
  exact fun hs => Or.inl ⟨hs, Or.inl hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .attorney116
    crimeFact := some .convicted
    valuedAt := some .ruling }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2008도6944-2 — 검증용(사후 검증)

법원의 결론: 명한 추징이 옳다(요건과 금액)
[s11] 원문: "추징액의 산정기준시기, 추징액의 산정방법에 관한 법리를 오해한 위법 등이 없다"

**미증명** (no_facts): 취득한 금품의 가액(total), 지출한 비용, 명한 추징액(ordered)이 "판시 금원"이라고만 되어 있다(s11). 지출 비용을 공제할 수 없다는 것은 일반 법리(s10)이고 이 사건의 비용 지출을 인정한 구절은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "변호사법 제116조" -/
  f1 : w.basis = .attorney116
  /-- [s9] 원문: "피고인이 판시 변호사법 위반의 범행을 저질렀음을 인정할 수 있으므로" -/
  f2 : w.crimeFact = some .convicted

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .attorney116
    crimeFact := some .convicted }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.Confiscation.Cases.C2008Do6944
