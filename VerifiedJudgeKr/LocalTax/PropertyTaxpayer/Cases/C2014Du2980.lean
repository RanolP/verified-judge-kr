import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Rules

/-!
# 대법원 2016-12-29 선고 2014두2980 (아파트 동·호수 분양이 무효로 확정되었으나 수 분양자가 당초 분양받은 아파트에 임시로 거주하고 있는 경우에 임시로 거주한 자가 아닌 주택조합을 당해 아파트의 재산세 납세의무자로 볼 수 있는지 여부)

원문: precedent-kr `일반행정/대법원/대법원_2016-12-29_2014두2980.md` (sha256 `2d56d21ea77361de…`).
문장 대장: `docs/prop107/ledger/2014두2980.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyTaxpayer.Cases.C2014Du2980

namespace I1

/-!
## 쟁점 2014두2980-1 — 검증용(사후 검증)

법원의 결론: 지목된 사람은 납세의무자가 아니다(파기환송은 그 방향)
[s21] 원문: "재건축조합인 원고는 이 사건 아파트에 관하여 재산세 납세의무자인 사실상 소유자에 해당할 수 없다"

**미증명** (no_facts): 법리는 "특별한 사정이 없는 한"이다. 특별한 사정이 없다는 사실이나 판단 문장이 판결문에 없어 ¬ 특별한 사정을 채울 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "재건축조합인 원고" -/
  f1 : w.holding = some .unionForMemberUnits

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ w.unionSpecialCircumstance → ¬ ActualOwner w := by
  intro hs h
  have e := hf.f1
  cases h <;> simp_all

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    holding := some .unionForMemberUnits }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014두2980-2 — 검증용(사후 검증)

법원의 결론: 지목된 사람은 납세의무자가 아니다(파기환송은 그 방향)
[s26] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (vocab_gap): 판결은 "해당 재산을 일시 관리하는 자는 사용자에 해당하지 아니한다"를 일반 법리로 적었으나 일시 관리를 나타내는 어휘가 없다. 어휘를 더해도 원고가 일시 관리자라는 것은 다툰 원심 판단("잠정적으로 관리하고 있을 따름")이라 전제로 받으면 결론과 같다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "2007년분부터 2012년분까지의 재산세" -/
  f1 : 20070101 ≤ w.taxDate ∧ w.taxDate ≤ 20121231
  /-- [s15] 원문: "재건축조합인 원고" -/
  f2 : w.holding = some .unionForMemberUnits

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxDate := 20080601
    holding := some .unionForMemberUnits }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.PropertyTaxpayer.Cases.C2014Du2980
