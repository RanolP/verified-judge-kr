import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2009-01-30 선고 2007다65245 (손해배상(지))

원문: precedent-kr `민사/대법원/대법원_2009-01-30_2007다65245.md` (sha256 `48c2fbc2bf0d2b0e…`).
문장 대장: `docs/tort766/ledger/2007다65245.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2007Da65245

namespace I1

/-!
## 쟁점 2007다65245-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s28] 원문: "피고들의 소멸시효 항변을 배척한 것은 정당하고"

**미증명** (no_facts): 판결문에 이 사건 손해배상청구의 소 제기일(권리행사일)을 말하는 구절이 없다. ¬ ShortLapsed w는 w.claimDate가 있어야 증명된다. 가처분신청을 한 사실(s26)은 날짜가 없고, 그 신청은 기각되었다고 한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "피고들의 침해행위가 불법행위로서 손해배상을 청구할 수 있다는 것" -/
  f1 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "특허법원 판결이 확정된 2005. 1. 28.에 이르러서야 원고가 피고들의 침해행위가 불법행위로서 손해배상을 청구할 수 있다는 것을 알았다고 판단한 다음" -/
  a1 : w.knewOn 20050128
  /-- [s28] 원문: "2005. 1. 28.에 이르러서야 원고가 피고들의 침해행위가 불법행위로서 손해배상을 청구할 수 있다는 것을 알았다고 판단한 다음" -/
  a2 : ∀ k, w.knewOn k → 20050128 ≤ k

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ c, c ≤ addYears 20050128 3 → ¬ ShortRunOut w c := by
  intro c hc ⟨_, k, hk, hlt⟩
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt (le_addYears_of_le (ha.a2 k hk) hc))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewOn := fun d => d = 20050128 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2007Da65245
