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

**미증명** (circular): 전제 a1(s14 '현저히 정의와 공평의 관념에 반한다')은 다툰 점 그 자체이고, 거기서 결론까지는 `DefenseBarred`의 한 갈래를 고르는 것뿐이다. 이 유형의 요건인 '같은 조건의 다른 채권자가 변제를 받았다'는 것과 같은 정도의 사정(2012다202819 전원합의체 s83)도 판결문에 없다. 법원이 중심으로 든 객관적 장애사유(a2)로 가려면 2009. 3. 16.부터 상당한 기간 안에 제소했다는 판단이 있어야 하는데 없다(소 제기일은 s10이 소개한 피고의 항변에만 나온다). 군의문사 진상규명결정에는 3년 안이면 상당한 기간이라는 법리도 없다(2013다206429 s12).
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
