import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2020-12-10 선고 2020도6425 (저작권법위반)

원문: precedent-kr `형사/대법원/대법원_2020-12-10_2020도6425.md` (sha256 `cc4d1117ee369ce9…`).
문장 대장: `docs/copyright/ledger/2020도6425.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2020Do6425

namespace I1

/-!
## 쟁점 2020도6425-1 — 검증용(사후 검증)

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s31] 원문: "회복저작물을 원저작물로 하는 2차적저작물의 이용행위에 포함된다고 봄이 타당하다"

**미증명** (rule_gap): 부칙 제4조 제3항의 이용행위에서 빠지는지는 "사회통념상 새로운 저작물로 볼 정도"인지에 달려 있다(s19). 이를 아래 사실에서 판정하는 규칙이 없고, s30의 "단정하기 어렵다"는 그 하나로 결론이 정해지는 판단(증명 부족)이라 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "□□□□년판『◇◇』1권은 위 회복저작물을 번역한 2차적저작물이다" -/
  f1 : w.claimIsTranslation

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimIsTranslation := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2020Do6425
