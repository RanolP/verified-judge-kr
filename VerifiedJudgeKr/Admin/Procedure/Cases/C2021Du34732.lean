import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2021-09-30 선고 2021두34732 (민간특례사업제안수용결정취소처분등취소)

원문: precedent-kr `일반행정/대법원/대법원_2021-09-30_2021두34732.md` (sha256 `4a3d0967e5c4efb0…`).
문장 대장: `docs/admproc21/ledger/2021두34732.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2021Du34732

namespace I1

/-!
## 쟁점 2021두34732-1 — hold-out(사후 검증)

법원의 결론: 이유 제시(제23조) 절차를 어기지 않았다
[s74] 원문: "원심판단을 충분히 수긍할 수 있고 여기에 행정절차법 제23조 제1항의 이유제시에 관한 법리를 오해한 잘못이 없다"

**미증명** (other): 순환: 처분 전에 사유를 알린 사실은 있으나, 이를 종합해 근거와 이유를 충분히 알 수 있었다는 판단(w.knowable, s73)이 바로 다툰 점의 결론이다. 거부처분서가 근거 조항과 사유를 적었는지는 판결문에 없어 처분서 기재로도 증명할 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "원고의 공원조성계획변경신청을 거부하고" -/
  f1 : w.act = .refusal
  /-- [s21] 원문: "2019. 6. 10. 원고의 공원조성계획변경신청을 거부하고" -/
  f2 : w.dispDate = 20190610
  /-- [s21] 원문: "원고의 공원조성계획변경신청을 거부하고" -/
  f3 : w.subject = .general
  /-- [s71] 원문: "이 사건 거부처분에 앞서 원고에게 원고가 제출한 공원조성계획변경안이 도시계획심의위원회에서 부결되었다는 취지와 그 이유를 통지하였다" -/
  f4 : w.toldBefore = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .refusal
    dispDate := 20190610
    toldBefore := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2021Du34732
