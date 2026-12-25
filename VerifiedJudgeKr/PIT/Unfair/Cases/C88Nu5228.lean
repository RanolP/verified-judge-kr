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

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "소득세법 제55조 제2항" -/
  f1 : w.basis = .art55
  /-- [s9] 원문: "아들인 원고 3에게" -/
  f2 : w.kin = some .child

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "원고 3에 대한 양도를 증여로 볼 수 없고" -/
  a1 : w.deal = .saleDeemedGift

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ GiftDenied w := by
  intro h
  have hd := h.1
  rw [ha.a1] at hd
  cases hd

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art55
    kin := some .child
    deal := .saleDeemedGift }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C88Nu5228
