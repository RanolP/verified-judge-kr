import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 인천지방법원 None 선고 2023구합56402 (고용안정장려금 회수결정처분 취소 등)

원문: precedent-kr `일반행정/하급심/인천지방법원_0000-00-00_2023구합56402.md` (sha256 `9e28030369670067…`).
문장 대장: `docs/empins70/ledger/2023구합56402.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2023GuHap56402

namespace I1

/-!
## 쟁점 2023구합56402-1 — 검증용(사후 검증)

법원의 결론: 처분이 위법하다(반환청구가 이유 없다)
[s37] 원문: "처분사유가 부존재하거나 재량권을 일탈？남용하여 위법하므로 취소되어야 한다"

**미증명** (rule_gap): 순환: 법원은 (1) 감원방지기간에 고용조정으로 이직시켰다고 보기 어려워 처분사유가 없고 (2) 그렇지 않더라도 재량권 일탈·남용이라고 했다. (1) 규칙의 revokeLayoff에서 처분사유 없음(NoGround)은 고용조정된 근로자 몫을 넘은 경우뿐이고, 고용조정이 아니거나 다른 사업장의 사업종료로 이직한 경우를 정하지 않는다. (2) Overridden w는 다툰 점의 결론인 w.abuse를 그대로 받아야 한다. '원고의 의무해태에서 비롯된 것이라고 보기 어렵고'(s36)는 재량권 남용의 한 사정으로 든 것이어서 독립한 취소사유(w.excusable)로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "출산육아기 고용안정장려금의 지급을 신청하여" -/
  f1 : w.program = .subsidy
  /-- [s16] 원문: "고용조정하였다는 이유로 고용보험법 제35조 제3항" -/
  f2 : w.measure = .revokeLayoff
  /-- [s11] 원문: "26,532,570원(이하 ‘이 사건 고용안정장려금’)을 지급받았다" -/
  f3 : w.recipient = some .self
  /-- [s11] 원문: "26,532,570원(이하 ‘이 사건 고용안정장려금’)을 지급받았다" -/
  f4 : w.grossPaid = some 26532570
  /-- [s16] 원문: "이 사건 고용장려금을 회수하는 결정을 통보하였다" -/
  f5 : w.ordered = some 26532570
  /-- [s16] 원문: "2023. 7. 6." -/
  f6 : w.disposedOn = some 20230706

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ Mandatory w := by
  simp [Mandatory, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    measure := .revokeLayoff
    recipient := some .self
    grossPaid := some 26532570
    ordered := some 26532570
    disposedOn := some 20230706 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.EmploymentInsurance.Cases.C2023GuHap56402
