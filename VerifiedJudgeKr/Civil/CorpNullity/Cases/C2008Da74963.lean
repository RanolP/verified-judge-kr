import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2010-02-25 선고 2008다74963 (대여금)

원문: precedent-kr `민사/대법원/대법원_2010-02-25_2008다74963.md` (sha256 `1f07a5338124857e…`).
문장 대장: `docs/corpnull429/ledger/2008다74963.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2008Da74963

namespace I1

/-!
## 쟁점 2008다74963-1 — 보정용

법원의 결론: 분할 전 채무를 갚을 책임이 없다
[s15] 원문: "대우가 원고에 대하여 별도로 이 사건 분할계획에 대한 이의제출을 최고하지 않았다 하더라도 이로써 이 사건 분할계획에 따라 배제된 피고들의 연대책임이 부활된다고 할 수는 없다고 판단하였는바, 이러한 원심의 조치는 위 법리와 기록에 비추어 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 순환: 결론에는 예측하지 못한 손해를 입을 우려가 없다는 평가(noSurprise)와, 국공채 반환채무가 출자한 재산에 관한 채무가 아니어서 신설회사들이 맡은 채무가 아니라는 판단이 필요한데, 둘 다 상고이유로 다툰 점이다. 유효한 책임 제한 조항이 주주총회 결의로 정해졌다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "건설부문의 신설법인인 피고 주식회사 대우건설 무역부문의 신설법인인 피고 주식회사 대우인터내셔널" -/
  f1 : w.respondent = some .recipient
  /-- [s10] 원문: "분할계획(아래에서는 ‘이 사건 분할계획’이라고 한다)을 승인하는 특별결의를 하였는데" -/
  f2 : w.route = some .resolution
  /-- [s10] 원문: "신설회사는 이 사건 분할계획에서 별도로 정하지 않는 한 분할회사의 채무 중에서 출자한 재산에 관한 채무(책임을 포함한다)만을 부담하며" -/
  f3 : w.clause = some .contributed

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.route = some .resolution ∧ ClauseValid w := by
  exact ⟨hf.f2, Or.inl hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    respondent := some .recipient
    route := some .resolution
    clause := some .contributed }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2008Da74963
