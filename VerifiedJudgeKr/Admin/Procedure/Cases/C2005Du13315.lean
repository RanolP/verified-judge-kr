import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2007-05-10 선고 2005두13315 (주택건설사업계획승인신청서반려처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2007-05-10_2005두13315.md` (sha256 `331993fbb538b4e0…`).
문장 대장: `docs/admproc21/ledger/2005두13315.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2005Du13315

namespace I1

/-!
## 쟁점 2005두13315-1 — 보정용

법원의 결론: 이유 제시(제23조) 절차를 어기지 않았다
[s17] 원문: "행정처분의 근거와 이유 제시의무에 관한 법리오해의 위법이 없다"

**미증명** (other): 순환: 처분까지의 경과에 비추어 원고가 거부의 근거와 이유를 충분히 알 수 있었다는 판단이 이 쟁점의 결론이라 knowable을 전제로 받지 않았다. 처분서에 근거 규정을 구체적으로 적지 않았으므로 처분서의 기재만으로는 이유 제시가 충분하다는 결론이 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "그 신청을 반려한 이 사건 처분" -/
  f1 : w.act = .refusal
  /-- [s17] 원문: "피고가 근거 규정을 구체적으로 표시하지 않았다" -/
  f2 : w.docLaw = false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.docLaw = false := by
  exact hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .refusal }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2005Du13315
