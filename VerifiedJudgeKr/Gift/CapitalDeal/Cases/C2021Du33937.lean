import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2021-10-14 선고 2021두33937 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2021-10-14_2021두33937.md` (sha256 `0319a7d1427bc4ff…`).
문장 대장: `docs/gift38/ledger/2021두33937.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2021Du33937

namespace I1

/-!
## 쟁점 2021두33937-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s21] 원문: "원심의 이러한 판단은 정당하고, 거기에 이 사건 법률 조항의 적용범위에 관한 법리오해 등의 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: void_25195
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "제41조 제1항(이하 ‘이 사건 법률 조항’이라 한다)에서 정한 이익을 얻었다고 보아" -/
  f1 : w.basis = some .specificCorp
  /-- [s11] 원문: "2014. 2. 21. 대통령령 제25195호로 개정되어" -/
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

end VJK.Gift.CapitalDeal.Cases.C2021Du33937
