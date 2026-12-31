import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2023-03-09 선고 2021다202903 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2023-03-09_2021다202903.md` (sha256 `8b5c35a4e723db55…`).
원심: 서울고등법원 2020-12-11 선고 2019나2058347, precedent-kr `민사/하급심/서울고등법원_2020-12-11_2019나2058347.md` (sha256 `a48898b59c97ef2f…`).
문장 대장: `docs/tort766/ledger/2021다202903.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2021Da202903

namespace I2

/-!
## 쟁점 2021다202903-2 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s37] 원문: "이러한 원심의 판단에는 국가배상청구권의 소멸시효에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다"

**미증명** (other): 순환: 불법구금이 중대한 인권침해사건·조작의혹사건에 해당하는가(pastHistory34)가 바로 상고심에서 다툰 점이고 원심과 대법원이 갈렸다(s30, s32~s37). s35의 평가를 전제로 받으면 LongExcluded w가 한 걸음에 나온다. 사건의 사실에서 제4호 해당을 끌어내는 규칙은 없다. 위헌결정 당시 소가 계속 중이었다는 사실은 원심 a52에서 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "피고 소속 안기부 수사관" -/
  f1 : w.debtor = .state
  /-- [원심 서울고등법원 2020-12-11 선고 2019나2058347 · a52] 원문: "원고들의 소가 위 헌법재판소 2014헌바148 등 결정 선고 전에 법원에 계속되어 있었던 이상"
  상급심에서 파기·배척되지 않음: 대법원은 불법구금이 중대한 인권침해·조작의혹사건에 해당하지 않는다고 본 원심 판단만 파기했다(s32~s37). 소 제기와 계속 시점은 소송상 사실로 다투어지지 않았다. -/
  f2 : w.pendingAtUnconst = true
  /-- [원심 서울고등법원 2020-12-11 선고 2019나2058347 · a58] 원문: "2018. 6. 2. 제기되었음이 기록상 명백하므로"
  상급심에서 파기·배척되지 않음: 대법원은 불법구금이 중대한 인권침해·조작의혹사건에 해당하지 않는다고 본 원심 판단만 파기했다(s32~s37). 소 제기와 계속 시점은 소송상 사실로 다투어지지 않았다. -/
  f3 : w.claimDate = some 20180602

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s35] 원문: "원고 1에 대한 수사발표 및 보도자료 배포, 지명수배, 불법구금은 모두 중대한 인권침해사건·조작의혹사건을 구성하는 일부분이고" -/
  a1 : w.pastHistory34

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    pastHistory34 := True
    pendingAtUnconst := true
    claimDate := some 20180602 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2021Da202903
