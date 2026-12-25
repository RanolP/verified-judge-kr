import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 1991-06-25 선고 90누6149 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-06-25_90누6149.md` (sha256 `c99327a6a1f28035…`).
문장 대장: `docs/nts48/ledger/90누6149.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C90Nu6149

namespace I2

/-!
## 쟁점 90누6149-2 — hold-out(사후 검증)

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s12] 원문: "원심의 조처는 정당하고"

**미증명** (rule_gap): 다툼: 과세특례 변경 통지를 받지 않은 것이 정당한 사유인가. 이 점을 일반 형태로 말하는 문장(s11)은 이 판결의 결론 그 자체라 자기 법리로 쓰면 순환이다. 이 판결보다 앞선 같은 법리의 판결은 영역 판결문에서 확인하지 못했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고가 과세특례자로 변경된 후" -/
  f1 : w.convertedToSimplified = true
  /-- [s12] 원문: "신고 납부하여야 할 의무를 이행하지 아니하였다" -/
  f2 : w.reportedShort = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    convertedToSimplified := true
    reportedShort := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Penalty.Cases.C90Nu6149
