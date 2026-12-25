import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 2002-08-23 선고 2002두66 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-08-23_2002두66.md` (sha256 `c26eac7a6d6ff778…`).
문장 대장: `docs/nts48/ledger/2002두66.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C2002Du66

namespace I1

/-!
## 쟁점 2002두66-1 — 보정용

법원의 결론: 가산세를 부과할 수 없다
[s9] 원문: "원심의 위와 같은 인정 및 판단은 수긍할 수 있고"

**미증명** (rule_gap): 다툼: 부칙 경과규정상 비과세로 이해할 여지, 회계법인 자문, 과세관청의 태도 등을 종합해 정당한 사유가 있는가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다. 원심의 "알지 못한 것이 무리가 아니어서"는 결론과 같은 판단이다. 2002두66 s7의 법리는 견해 대립 "등으로 인해 … 무리가 아니었다"는 요건을 그대로 요구한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고가 그 의무를 게을리 한" -/
  f1 : w.reportedShort = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedShort := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Penalty.Cases.C2002Du66
