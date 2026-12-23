import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2006-10-27 선고 2005다32913 (예치금)

원문: precedent-kr `민사/대법원/대법원_2006-10-27_2005다32913.md` (sha256 `900c7aa33dd39fe7…`).
문장 대장: `docs/tort766/ledger/2005다32913.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2005Da32913

namespace I1

/-!
## 쟁점 2005다32913-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s17] 원문: "피고의 소멸시효 완성의 항변을 배척한 결론에 있어서는 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "위 2003. 8. 20.자 준비서면에서 사용자로서의 손해배상책임을 주장하기에 이른 사실" -/
  f1 : w.claimDate = some 20030820
  /-- [s16] 원문: "사용자로서의 손해배상책임을 주장하기에 이른 사실" -/
  f2 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "원고는 위 2003. 8. 20.자 준비서면을 제출한 시점에서 손해 및 가해자를 현실적이고도 구체적으로 인식한 것으로 봄이 상당하다" -/
  a1 : ∀ k, w.knewOn k → 20030820 ≤ k

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ShortLapsed w := by
  refine not_short_of_knew w 20030820 hf.f1 (fun k hk => ?_)
  have h : (20030820 : Nat) ≤ k := ha.a1 k hk
  show (20030820 : Nat) ≤ k + 3 * 10000
  omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20030820
    knewOn := fun d => d = 20030820 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2005Da32913
