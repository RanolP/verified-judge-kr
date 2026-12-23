import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1984-10-23 선고 84누570 (제2차납세의무자지정처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-10-23_84누570.md` (sha256 `841f1053eb511a34…`).
문장 대장: `docs/nts39/ledger/84누570.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C84Nu570

namespace I1

/-!
## 쟁점 84누570-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "원심판결을 파기하고, 다시 심리판단케 하기 위하여 사건을 원심법원에 환송하기로"

**미증명** (court_undetermined): 대법원은 원고를 명의만의 주주라고 본 원심의 사실인정이 채증법칙에 어긋난다고 하여 파기환송했을 뿐, 원고가 제2차 납세의무를 지는지는 판단하지 않았다("반증이 없는 한 위 회사의 주주겸 감사라 하지 않을 수 없는바", 다시 심리판단케 함).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "65,000주의 주주로 위 회사의 주주이동명세서 및 주주명부에 기재되어 있고" -/
  f1 : w.role = .shareholder
  /-- [s11] 원문: "위 회사의 감사로 수차 취임하고 현재도 그 감사로 재임중인 사실을 인정할 수 있으니" -/
  f2 : w.officerPost = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    officerPost := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C84Nu570
