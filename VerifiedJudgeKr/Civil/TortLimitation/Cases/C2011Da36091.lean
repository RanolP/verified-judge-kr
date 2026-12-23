import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2011-10-13 선고 2011다36091 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2011-10-13_2011다36091.md` (sha256 `2caef573941ae31b…`).
문장 대장: `docs/tort766/ledger/2011다36091.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2011Da36091

namespace I1

/-!
## 쟁점 2011다36091-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s15] 원문: "피고의 이 사건 소멸시효 완성 항변은 신의성실의 원칙에 반하는 권리남용으로서 허용될 수 없다 할 것인바, 같은 취지의 원심판단은 정당하다"

이 판결이 스스로 세운 법리로 증명함: abuse_types
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고들의 이 사건 국가배상청구권" -/
  f1 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "피고 자신의 책임으로 빚어진 권리행사의 장애상태 때문에 소멸시효기간이 경과하였다는 점을 이유로 들어 망인과 그 유족들에 대한 이 사건 손해배상책임마저도 면하는 결과를 인정한다면, 이는 현저히 정의와 공평의 관념에 반한다고 할 것이다" -/
  a1 : w.grosslyUnfair
  /-- [s13] 원문: "위 2009. 3. 16. 전까지의 기간 동안에는 원고들이 피고를 상대로 이 사건 손해배상청구를 할 수 없는 객관적 장애가 있었다고 보아야만 할 것이고" -/
  a2 : w.barLiftedOn 20090316

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : DefenseBarred w := by
  exact Or.inr (Or.inl ha.a1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    grosslyUnfair := True
    barLiftedOn := fun d => d = 20090316 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2011Da36091
