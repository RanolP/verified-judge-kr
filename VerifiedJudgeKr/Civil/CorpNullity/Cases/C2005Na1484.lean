import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대구고등법원 2006-04-14 선고 2005나1484 (물품대금)

원문: precedent-kr `민사/하급심/대구고등법원_2006-04-14_2005나1484.md` (sha256 `9a66ba199551eac8…`).
문장 대장: `docs/corpnull429/ledger/2005나1484.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2005Na1484

namespace I1

/-!
## 쟁점 2005나1484-1 — hold-out(사후 검증)

법원의 결론: 분할 전 채무를 갚을 책임이 있다
[s120] 원문: "분할 전의 회사채무인 이 사건 공사잔대금 채무를 변제할 책임이 있고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "소외 3 주식회사를 설립하기로 하고" -/
  f1 : w.respondent = some .recipient
  /-- [s24] 원문: "소외 2 주식회사는 2001. 7. 25. 원고가 위 전기공사에 필요한 전기판넬을 제작하여" -/
  f2 : w.basisOn = some 20010725
  /-- [s42] 원문: "2003. 5. 1." -/
  f3 : w.splitOn = some 20030501
  /-- [s42] 원문: "임시주주총회에서 특별결의에 의한 승인을 얻은 후" -/
  f4 : w.route = some .resolution
  /-- [s42] 원문: "이의를 제출하도록 공고한 다음" -/
  f5 : w.publicNotice = some true
  /-- [s36] 원문: "승계하나, 의무는 승계하지 않고" -/
  f6 : w.clause = some .nothing

theorem holding (w : World) (hf : Findings w) : SplitLiable w := by
  have _ := hf.f4
  have _ := hf.f5
  exact liable_of_not_limited w _ hf.f1 (Or.inr (Or.inr (Or.inr ⟨_, _, hf.f2, hf.f3, by decide⟩))) (not_limited_of_nothing w hf.f4 hf.f6 hf.f3 (by decide))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    respondent := some .recipient
    basisOn := some 20010725
    splitOn := some 20030501
    route := some .resolution
    publicNotice := some true
    clause := some .nothing }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005나1484-2 — hold-out(사후 검증)

법원의 결론: 분할 전 채무를 갚을 책임이 있다
[s122] 원문: "분할합병 전의 회사채무인 이 사건 공사잔대금 채무를 변제할 책임이 있다"

**미증명** (no_facts): 순환: 피고가 받은 전기공사업의 분할합병 전에 분할되는 회사가 이 채무를 부담했는지는 앞 분할의 연대책임(쟁점 1)이라는 다툰 결론에 기댄다. 책임 제한이 서지 않는다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s49] 원문: "전기공사업 부분을 분할하여 피고가 이를 합병하기로 하고" -/
  f1 : w.respondent = some .recipient
  /-- [s55] 원문: "피고는 2003. 7. 11.에 각 위 분할합병에 따른 등기를 마쳤다" -/
  f2 : w.splitOn = some 20030711
  /-- [s54] 원문: "각 임시주주총회에서 특별결의에 의한 승인을 얻은 후" -/
  f3 : w.route = some .resolution
  /-- [s54] 원문: "이의를 제출하도록 각 공고한 다음" -/
  f4 : w.publicNotice = some true
  /-- [s51] 원문: "의무는 승계하지 않고" -/
  f5 : w.clause = some .nothing

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ Limited w := by
  exact not_limited_of_nothing w hf.f3 hf.f5 hf.f2 (by decide)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    respondent := some .recipient
    splitOn := some 20030711
    route := some .resolution
    publicNotice := some true
    clause := some .nothing }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C2005Na1484
