import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2023-11-30 선고 2020도10180 (저작권법위반[저작인격권 침해로 인한 저작권법위반죄 해당 여부가 문제된 사건])

원문: precedent-kr `형사/대법원/대법원_2023-11-30_2020도10180.md` (sha256 `e81c129a6b1b4c18…`).
문장 대장: `docs/copyright/ledger/2020도10180.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2020Do10180

namespace I1

/-!
## 쟁점 2020도10180-1 — 검증용(사후 검증)

법원의 결론: 침해(유죄·책임 인정 방향)
[s26] 원문: "저작자인 피해자의 명예를 훼손하였다고 볼 수 있다"

**미증명** (rule_gap): 명예를 침해할 위험(제136조 제2항 제1호)은 객관적 제반 사정을 종합해 판단하라는 기준(s12)만 있고 어떤 사실이 있으면 위험이 인정되는지의 규칙이 없다. s24의 "의심의 대상이 될 위험"은 그 요건의 판단 자체여서 전제로 받지 않았다. 성명표시권 침해 부분만으로는 유죄를 말할 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "저작자인 피해자의 성명을 표시하지 않은 채 마치 자신의 저작물인 것처럼 게시하거나" -/
  f1 : w.misnamedAuthorInService

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    misnamedAuthorInService := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2020도10180-2 — 검증용(사후 검증)

법원의 결론: 침해(유죄·책임 인정 방향)
[s26] 원문: "동일성유지권을 침해하여 피해자의 사회적 가치나 평가가 침해될 위험이 있는 상태를 야기함으로써"

**미증명** (rule_gap): 동일성유지권 침해와 명예 침해 위험을 함께 요구하는 범죄의 규칙이 없다. 위험 판단(s25)은 그 요건 자체다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "임의로 내용을 더하거나 구성을 변경하여 게시하였다" -/
  f1 : w.changedContentWithoutConsent

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    changedContentWithoutConsent := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Copyright.Ledger.Cases.C2020Do10180
