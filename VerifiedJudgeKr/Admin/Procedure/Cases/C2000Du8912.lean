import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2002-05-17 선고 2000두8912 (토지형질변경불허가처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2002-05-17_2000두8912.md` (sha256 `669ec3ffefdd7065…`).
문장 대장: `docs/admproc21/ledger/2000두8912.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2000Du8912

namespace I1

/-!
## 쟁점 2000두8912-1 — 보정용

법원의 결론: 이유 제시(제23조) 절차를 어기지 않았다
[s10] 원문: "피고가 근거규정을 단지 '도시계획법'이라고만 하였다고 하여 그 처분 자체를 위법하다고 할 수 없다"

**미증명** (other): 순환: 적법하다는 결론은 원고가 근거와 이유를 알 수 있었다는 평가(knowable)에서 나오는데 이것이 이 판결에서 다툰 점에 대한 결론이다(s10). 불허 이유로 든 조림 목적 이용이 거부의 구체적 사유를 처분서에 적은 것인지(docFacts)도 원고가 다투어 전제로 받지 않았다. 처분서에 근거 조항을 적었다는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "이 사건 임야에 대한 토지형질변경허가신청을 하였으나, 피고가 1998. 12. 4. 이 사건 임야는 1996년 입목벌채 허가한 바와 같이 조림목적으로 이용하는 것이 타당하다는 이유로 불허하는 이 사건 처분" -/
  f1 : w.act = .refusal
  /-- [s7] 원문: "원고가 1998. 11. 12. 피고에게" -/
  f2 : w.person = .addressee
  /-- [s7] 원문: "토지형질변경허가신청" -/
  f3 : w.subject = .general
  /-- [s7] 원문: "1998. 12. 4." -/
  f4 : w.dispDate = 19981204

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .refusal
    dispDate := 19981204 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2000Du8912
