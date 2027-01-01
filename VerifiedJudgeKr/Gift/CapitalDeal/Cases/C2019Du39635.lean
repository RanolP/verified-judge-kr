import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2021-10-28 선고 2019두39635 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2021-10-28_2019두39635.md` (sha256 `9f755fe5c8b89bd4…`).
문장 대장: `docs/gift38/ledger/2019두39635.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2019Du39635

namespace I1

/-!
## 쟁점 2019두39635-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s22] 원문: "원심판결 이유를 앞서 본 법리 등에 비추어 살펴보면, 위와 같은 원심판단에 상고이유 주장과 같이 위임입법의 한계, 2014년 개정 상증세법 제41조의 적용범위 등에 관한 법리오해 등의 잘못이 없다."

이 판결이 스스로 세운 법리로 증명함: void_25195
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "제41조 제1항에서 정한 이익을 얻었다고 보아" -/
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
## 쟁점 2019두39635-2 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s36] 원문: "조세법률주의의 원칙이나 소급과세금지의 원칙 등에 비추어 위법"

이 판결이 스스로 세운 법리로 증명함: no_decree_no_tax
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "2015년 개정 상증세법 제45조의5를 근거로" -/
  f1 : w.basis = some .specificCorpDeemed
  /-- [s33] 원문: "2016. 1. 1. 원고에 대한 이익의 증여가 있는 것으로 보아" -/
  f2 : w.giftDate = some 20160101

theorem holding (w : World) (hf : Findings w) : ¬ Lawful w := by
  intro h
  exact absurd (h.deemedDecree hf.f1 20160101 hf.f2) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .specificCorpDeemed
    giftDate := some 20160101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.CapitalDeal.Cases.C2019Du39635
