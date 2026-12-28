import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2017-08-29 선고 2016두44186 (산업단지개발계획변경신청거부처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2017-08-29_2016두44186.md` (sha256 `d8f4faae5a78ea5f…`).
문장 대장: `docs/admproc21/ledger/2016두44186.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2016Du44186

namespace I1

/-!
## 쟁점 2016두44186-1 — 검증용(사후 검증)

법원의 결론: 이유 제시(제23조) 절차를 어겼다
[s35] 원문: "이 사건 처분은 근거와 이유를 제시하지 않은 것으로서 위법하다고 보아야 한다"

**미증명** (other): 순환: 처분서가 실질적인 이유 없이 결과만 통보했다는 점(s32)과 원고가 거부 이유를 알 수 없었다는 점(s33)이 이 판결에서 다툰 결론이라 docFacts = false나 knowable의 부정을 전제로 받지 않았다. 처분서에 적힌 문구(s27)만으로는 거부의 구체적 사유를 적지 않았다고 말할 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "이 사건 신청을 거부하는 내용의 이 사건 처분을 하였음" -/
  f1 : w.act = .refusal
  /-- [s20] 원문: "원고는 이 사건 산업단지 안에 당초 산업단지개발계획상 녹지용지로 지정되어 있던 사업부지를 소유하고 있었는데, 사업부지에서 폐기물처리사업을 하기 위하여 피고에게 사업부지에 관한 산업단지개발계획을 당초 녹지용지에서 폐기물처리시설용지로 변경해 달라는 내용의 신청" -/
  f2 : w.person = .addressee
  /-- [s20] 원문: "산업단지개발계획을 당초 녹지용지에서 폐기물처리시설용지로 변경해 달라는 내용의 신청" -/
  f3 : w.subject = .general
  /-- [s27] 원문: "피고는 2015. 4. 10." -/
  f4 : w.dispDate = 20150410

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .refusal
    dispDate := 20150410 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2016Du44186
