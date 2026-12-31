import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 1989-05-09 선고 88누5228 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-05-09_88누5228.md` (sha256 `f356e3d568efc337…`).
문장 대장: `docs/pit101/ledger/88누5228.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C88Nu5228

namespace I1

/-!
## 쟁점 88누5228-1 — hold-out(사후 검증)

법원의 결론: 처분이 위법하다(부인 요건 불충족 또는 시가 산정 위법)
[s12] 원문: "증여로 인정할 만한 자료도 없다고 한 원심판단은 정당"

이 판결이 스스로 세운 법리로 증명함: actual_gift
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "소득세법 제55조 제2항" -/
  f1 : w.basis = .art55
  /-- [s9] 원문: "아들인 원고 3에게" -/
  f2 : w.kin = some .child
  /-- [s9] 원문: "아들인 원고 3에게 양도하고 위 원고가 소외 1이 사망한 후인 1983.9.13. 다시 소외 2, 소외 3에게 양도한데 대하여 피고는 소외 1이 위 원고에게 양도한 부분에 대하여서는 상속세법 제34조 제1항에 의하여 증여로 의제하고" -/
  f3 : w.deal = .saleDeemedGift

theorem holding (w : World) (hf : Findings w) : ¬ GiftDenied w := by
  intro h
  have hd := h.1
  rw [hf.f3] at hd
  cases hd

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art55
    kin := some .child
    deal := .saleDeemedGift }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C88Nu5228
