import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2006-09-08 선고 2004두8170 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-09-08_2004두8170.md` (sha256 `50450c92ae7ee2ad…`).
문장 대장: `docs/cit28/ledger/2004두8170.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C2004Du8170

namespace I1

/-!
## 쟁점 2004두8170-1 — 보정용

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s9] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 판결문에 주주들이 특수관계자라는 구절도, 그 납입이 업무와 관련 없다는 구절도 없다(s9는 "이 사건 가지급금"이라 부르고 처분이 적법하다고만 한다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "그 신주 인수주주들이 납입하여야 할 주식인수대금의 일부로 대신 납입한 사실" -/
  f1 : w.pay = .paidForAnother

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : LendingLike w := by
  simp [LendingLike, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    pay := .paidForAnother }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C2004Du8170
