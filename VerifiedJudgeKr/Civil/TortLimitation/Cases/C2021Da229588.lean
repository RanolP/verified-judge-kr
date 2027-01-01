import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2023-04-27 선고 2021다229588 (근로에관한소송)

원문: precedent-kr `민사/대법원/대법원_2023-04-27_2021다229588.md` (sha256 `9bce981828df1083…`).
문장 대장: `docs/tort766/ledger/2021다229588.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2021Da229588

namespace I5

/-!
## 쟁점 2021다229588-5 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s68] 원문: "위와 같은 원심의 판단은 정당하고 거기에 상고이유 주장과 같은 소멸시효기간에 관한 법리를 오해한 잘못이 없다"

**미증명** (circular): 전제 a1의 날짜(2015. 2. 26.)는 법원이 소 제기일에서 3년을 거꾸로 센 날이다(s67). '그날까지는 손해 및 가해자를 알았다고 볼 수 없다'는 것은 다툰 점 그 자체이고 '소 제기 때 3년이 지나지 않았다'는 목표와 사실상 같은 말이어서, 규칙이 하는 일이 없다. 안 날을 사실에서 끌어낼 규칙이나 더 낮은 판단(가해자 인식, 인과관계 인식 등)도 판결문에 따로 없다(2027-01 검토에서 내림).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s67] 원문: "이 사건 소 제기일로부터 역산하여 3년이 되는 2015. 2. 26." -/
  f1 : w.claimDate = some 20180226

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s67] 원문: "이 사건 소 제기일로부터 역산하여 3년이 되는 2015. 2. 26. 당시 원고들이 피고가 사용사업주로서 원고들에게 차별적 처우의 불법행위를 하고 있다는 사실을 현실적, 구체적으로 인식하였다고 인정하기 어렵다고 보아" -/
  a1 : ∀ k, w.knewOn k → 20150226 ≤ k

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20180226 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I5

end VJK.Civil.TortLimitation.Cases.C2021Da229588
