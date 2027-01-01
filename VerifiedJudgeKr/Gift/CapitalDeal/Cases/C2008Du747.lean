import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2009-04-09 선고 2008두747 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-04-09_2008두747.md` (sha256 `a5a1e8fdef17377f…`).
문장 대장: `docs/gift38/ledger/2008두747.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2008Du747

namespace I1

/-!
## 쟁점 2008두747-1 — 보정용

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s40] 원문: "법시행령 제31조 제6항이 적용될 수 없다는 결론에 있어서는 정당"

이 판결이 스스로 세운 법리로 증명함: void_18177
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "법시행령 제31조 제6항에 따라 그 증여재산가액을 산정하여 증여세를 부과" -/
  f1 : w.basis = some .specificCorp
  /-- [s33] 원문: "법시행령 제31조 제6항에 따라 그 증여재산가액을 산정하여 증여세를 부과" -/
  f2 : w.decree316 = some 18177

theorem holding (w : World) (hf : Findings w) : ¬ Lawful w := by
  intro h
  exact h.decree hf.f1 18177 hf.f2 (Or.inl rfl)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .specificCorp
    decree316 := some 18177 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2008두747-2 — 보정용

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s37] 원문: "위 각 57번 내지 70번 부과처분이 위법하다고 판단한 것은 정당"

이 판결이 스스로 세운 법리로 증명함: void_18177
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "법시행령 제31조 제6항에 따라 그 증여재산가액을 산정하여 증여세를 부과" -/
  f1 : w.basis = some .specificCorp
  /-- [s33] 원문: "법시행령 제31조 제6항에 따라 그 증여재산가액을 산정하여 증여세를 부과" -/
  f2 : w.decree316 = some 18177

theorem holding (w : World) (hf : Findings w) : ¬ Lawful w := by
  intro h
  exact h.decree hf.f1 18177 hf.f2 (Or.inl rfl)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .specificCorp
    decree316 := some 18177 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.CapitalDeal.Cases.C2008Du747
