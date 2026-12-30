import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2019-12-13 선고 2018두41907 (인가공증인인가신청반려처분취소청구의소)

원문: precedent-kr `일반행정/대법원/대법원_2019-12-13_2018두41907.md` (sha256 `c165e2c05b8130e8…`).
문장 대장: `docs/admproc21/ledger/2018두41907.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2018Du41907

namespace I1

/-!
## 쟁점 2018두41907-1 — hold-out(사후 검증)

법원의 결론: 이유 제시(제23조) 절차를 어기지 않았다
[s38] 원문: "행정절차법상 이유제시 의무 등에 관한 법리를 오해한 잘못이 없다"

**미증명** (other): 순환: 처분이 든 '공증인의 적정 배치, 민원인의 편의 등 공익상 이유'가 거부의 구체적 사유인지가 다툼이고, 원심과 대법원은 모호하거나 구체적이지 않다고 보기 어렵다고 결론지었다(s37, s38). 그 평가를 w.docFacts = true나 w.knowable로 받지 않는다. 처분서에 근거 조항을 적었다는 구절도 없어 w.docLaw도 모른다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s52] 원문: "공증인가 신청을 반려하는 이 사건 처분을 하였다" -/
  f1 : w.act = .refusal
  /-- [s52] 원문: "공증인법 제15조의2에 따른 공증인가 신청을 반려하는 이 사건 처분" -/
  f2 : w.subject = .general
  /-- [s52] 원문: "2017. 5. 18." -/
  f3 : w.dispDate = 20170518

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .refusal
    dispDate := 20170518 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2018Du41907
