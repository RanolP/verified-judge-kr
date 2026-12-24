import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2020-06-11 선고 2017두40235 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2020-06-11_2017두40235.md` (sha256 `591e06065f3831dd…`).
문장 대장: `docs/nts47/ledger/2017두40235.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C2017Du40235

namespace I2

/-!
## 쟁점 2017두40235-2 — 검증용(사후 검증)

법원의 결론: 적법
[s39] 원문: "이와 같은 원심의 판단은 정당하다"

**미증명** (rule_gap): 다툼은 납부불성실가산세율을 내린 시행령 부칙 제4조(양도분부터 적용)가 위임 범위·평등·과잉금지에 어긋나 무효인지다. 위헌·위법 심사 규칙과 이자율 적용례 규칙이 없다. 원고의 납부 부족 사실도 대법원 판결문에 문장으로 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s39] 원문: "이와 같은 원심의 판단은 정당하다" -/
  f1 : w.kind = some .unpaid

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .unpaid }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.PenaltyKind.Cases.C2017Du40235
