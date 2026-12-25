import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2021-09-09 선고 2019두35695 (증여세부과처분취소[2016. 2. 5. 개정 전 구 상증세법 시행령 제31조 제6항이 무효인지 여부가 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2021-09-09_2019두35695.md` (sha256 `0287b5acad4a00d5…`).
문장 대장: `docs/gift38/ledger/2019두35695.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2019Du35695

namespace I1

/-!
## 쟁점 2019두35695-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s37] 원문: "원심의 이러한 판단은 정당하고, 거기에 상고이유 주장과 같이 2014년 개정 상증세법 제41조의 적용범위에 관한 법리오해"

이 판결이 스스로 세운 법리로 증명함: void_decree
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "제41조에서 정한 이익을 얻었다고 보아" -/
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

end I1

namespace I2

/-!
## 쟁점 2019두35695-2 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s45] 원문: "원심의 이러한 판단은 정당"

이 판결이 스스로 세운 법리로 증명함: void_decree
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "제41조에서 정한 이익을 얻었다고 보아" -/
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

end VJK.Gift.CapitalDeal.Cases.C2019Du35695
