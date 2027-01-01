import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2023-04-27 선고 2021다213477 (근로에관한소송)

원문: precedent-kr `민사/대법원/대법원_2023-04-27_2021다213477.md` (sha256 `e97136895c73c1e3…`).
문장 대장: `docs/tort766/ledger/2021다213477.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2021Da213477

namespace I4

/-!
## 쟁점 2021다213477-4 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s45] 원문: "원심의 판단에 상고이유 주장과 같이 소멸시효기간에 관한 법리를 오해하거나 그 기산점에 관하여 필요한 심리를 다하지 않은 등으로 판결에 영향을 미친 잘못이 없다"

**미증명** (circular): 전제 a1의 날짜(2015. 1. 18.)는 법원이 소 제기일에서 3년을 거꾸로 센 날이다(s44). '그날까지는 손해 및 가해자를 알았다고 볼 수 없다'는 것은 다툰 점 그 자체이고 '소 제기 때 3년이 지나지 않았다'는 목표와 사실상 같은 말이어서, 규칙이 하는 일이 없다. 안 날을 사실에서 끌어낼 규칙이나 더 낮은 판단(가해자 인식, 인과관계 인식 등)도 판결문에 따로 없다(2027-01 검토에서 내림).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s44] 원문: "이 사건 소 제기일로부터 역산하여 3년이 되는 2015. 1. 18." -/
  f1 : w.claimDate = some (addYears 20150118 3)

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s44] 원문: "이 사건 소 제기일로부터 역산하여 3년이 되는 2015. 1. 18. 당시 피고가 원고에 대하여 차별적 처우의 불법행위를 하고 있다는 사실을 인식하였다고 인정하기 어렵다고 보아" -/
  a1 : ∀ k, w.knewOn k → 20150118 ≤ k

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some (addYears 20150118 3) }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Civil.TortLimitation.Cases.C2021Da213477
