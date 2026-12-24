import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2022-03-11 선고 2019두56319 (증여세부과처분무효확인등)

원문: precedent-kr `세무/대법원/대법원_2022-03-11_2019두56319.md` (sha256 `53a33128040ed75c…`).
문장 대장: `docs/gift38/ledger/2019두56319.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2019Du56319

namespace I1

/-!
## 쟁점 2019두56319-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s17] 원문: "결국 위 조항은 모법의 규정 취지에 반할 뿐만 아니라 그 위임범위를 벗어난 것으로서 여전히 무효"

이 판결이 스스로 세운 법리로 증명함: void_decree
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "제41조에서 정한 이익을" -/
  f1 : w.basis = some .specificCorp
  /-- [s10] 원문: "2003. 12. 30. 대통령령 제18177호로 개정되어 2014. 2. 21. 대통령령 제25195호로 개정되기 전의 것" -/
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
## 쟁점 2019두56319-2 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s22] 원문: "그 위임범위를 벗어난 것으로서 무효"

이 판결이 스스로 세운 법리로 증명함: void_decree
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "제41조에서 정한 이익을" -/
  f1 : w.basis = some .specificCorp
  /-- [s10] 원문: "2014. 2. 21. 대통령령 제25195호로 개정되어 2016. 2. 5. 대통령령 제26960호로 개정되기 전의 것" -/
  f2 : w.decree316 = some 25195

theorem holding (w : World) (hf : Findings w) : ¬ Lawful w := by
  intro h
  exact h.decree hf.f1 25195 hf.f2 (Or.inr rfl)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .specificCorp
    decree316 := some 25195 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.CapitalDeal.Cases.C2019Du56319
