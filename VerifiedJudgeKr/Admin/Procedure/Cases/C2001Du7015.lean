import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2003-02-14 선고 2001두7015 (유흥주점영업자지위승계수리처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2003-02-14_2001두7015.md` (sha256 `0f9d8b588ad8ad28…`).
문장 대장: `docs/admproc21/ledger/2001두7015.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2001Du7015

namespace I1

/-!
## 쟁점 2001두7015-1 — 보정용

법원의 결론: 사전통지와 의견제출 기회 부여를 모두 어겼다
[s12] 원문: "원고에 대하여 위 규정 소정의 행정절차를 실시하고 이 사건 처분을 하였어야 했다"

**미증명** (no_facts): 예외 사유(제21조 제4항)나 적용 제외 사정이 주장되지 않았거나 없다는 구절이 없어 w.grounds를 알 수 없고, 청문을 했는지도 판결문에 없다. 사전통지 의무의 본문 위반만 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고가 1999. 5. 18. 위 신고를 수리하는 이 사건 처분을 한 사실" -/
  f1 : w.act = .successionAccept
  /-- [s8] 원문: "원고는 이 사건 건물부분에서 유흥주점영업을 하여 왔다" -/
  f2 : w.person = .formerOperator
  /-- [s8] 원문: "위 유흥주점의 영업자지위승계신고를 한 사실" -/
  f3 : w.subject = .general
  /-- [s8] 원문: "1999. 5. 18." -/
  f4 : w.dispDate = 19990518
  /-- [s13] 원문: "피고가 위 규정 소정의 행정절차를 실시하지 않고 이 사건 처분을 하였다" -/
  f5 : w.noticed = false
  /-- [s13] 원문: "피고가 위 규정 소정의 행정절차를 실시하지 않고 이 사건 처분을 하였다" -/
  f6 : w.opinionChance = false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : NoticeLacking w := by
  refine ⟨by simp [Adverse, hf.f1, hf.f2], Or.inr (Or.inr ⟨hf.f1, hf.f2⟩), ?_⟩
  intro h
  simp [NoticeDone, hf.f5] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .successionAccept
    person := .formerOperator
    dispDate := 19990518 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2001Du7015
