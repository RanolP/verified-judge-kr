import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Rules

/-!
# 대법원 2012-05-10 선고 2010두26223 (재산세부과 처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-05-10_2010두26223.md` (sha256 `80fdd245577bf04b…`).
문장 대장: `docs/prop107/ledger/2010두26223.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyTaxpayer.Cases.C2010Du26223

namespace I1

/-!
## 쟁점 2010두26223-1 — 보정용

법원의 결론: 지목된 사람이 납세의무자다(파기환송은 그 방향)
[s18] 원문: "원고가 이 사건 부동산에 관한 재산세 납부의무를 부담하기 때문이다"

이 판결이 스스로 세운 법리로 증명함: covenant_irrelevant
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2010. 3. 31. 법률 제10221호로 전부 개정되기 전의 것) 제183조 제1항" -/
  f1 : 20050105 ≤ w.taxDate
  /-- [s15] 원문: "피고가 2009. 7. 24." -/
  f2 : w.taxDate ≤ 20090724
  /-- [s15] 원문: "신탁원부상 이 사건 부동산의 위탁자로 표시되어 있는 원고" -/
  f3 : w.holding = some .truster
  /-- [s17] 원문: "신탁법에 의하여 수탁자 명의로 등기된 신탁재산" -/
  f4 : w.trustRegistered = some true

theorem holding (w : World) (hf : Findings w) : Liable w := by
  exact Or.inr (Or.inr (Or.inl ⟨hf.f3, hf.f4, Or.inl
    ⟨Nat.le_trans (by decide) hf.f1, Nat.lt_of_le_of_lt hf.f2 (by decide)⟩,
    fun g => absurd (Nat.le_trans g.2 hf.f2) (by decide)⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxDate := 20090601
    holding := some .truster
    trustRegistered := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyTaxpayer.Cases.C2010Du26223
