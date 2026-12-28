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

**미증명** (vocab_gap): 분할로 받는 회사가 아무 채무도 승계하지 않는다는 조항을 나타내는 Clause 값이 없다. contributed(출자받은 재산에 관한 채무만 부담)도 absent(책임 제한이 적혀 있지 않음)도 아니고, designated(승계하기로 따로 정한 채무만 부담)로 옮기면 구절보다 더 말하게 된다. designated로 보더라도 그 조항이 상법 제530조의9 제2항·제3항의 정함에 들지 않는다(designatedOk의 부정)는 것은 당사자가 다툰 점에 대한 법원의 결론(s113~s117)이라 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "소외 3 주식회사를 설립하기로 하고" -/
  f1 : w.respondent = some .recipient
  /-- [s120] 원문: "분할 전의 회사채무인 이 사건 공사잔대금 채무" -/
  f2 : w.debtBefore = some true
  /-- [s42] 원문: "2003. 5. 1." -/
  f3 : w.splitOn = some 20030501
  /-- [s42] 원문: "임시주주총회에서 특별결의에 의한 승인을 얻은 후" -/
  f4 : w.route = some .resolution
  /-- [s42] 원문: "이의를 제출하도록 공고한 다음" -/
  f5 : w.publicNotice = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : PreSplit w := by
  exact Or.inl hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    respondent := some .recipient
    debtBefore := some true
    splitOn := some 20030501
    route := some .resolution
    publicNotice := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005나1484-2 — hold-out(사후 검증)

법원의 결론: 분할 전 채무를 갚을 책임이 있다
[s122] 원문: "분할합병 전의 회사채무인 이 사건 공사잔대금 채무를 변제할 책임이 있다"

**미증명** (vocab_gap): 분할로 받는 회사가 아무 채무도 승계하지 않는다는 조항을 나타내는 Clause 값이 없다. contributed(출자받은 재산에 관한 채무만 부담)도 absent(책임 제한이 적혀 있지 않음)도 아니고, designated(승계하기로 따로 정한 채무만 부담)로 옮기면 구절보다 더 말하게 된다. designated로 보더라도 그 조항이 상법 제530조의9 제2항·제3항의 정함에 들지 않는다(designatedOk의 부정)는 것은 당사자가 다툰 점에 대한 법원의 결론(s113~s117)이라 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s49] 원문: "전기공사업 부분을 분할하여 피고가 이를 합병하기로 하고" -/
  f1 : w.respondent = some .recipient
  /-- [s55] 원문: "피고는 2003. 7. 11.에 각 위 분할합병에 따른 등기를 마쳤다" -/
  f2 : w.splitOn = some 20030711
  /-- [s54] 원문: "각 임시주주총회에서 특별결의에 의한 승인을 얻은 후" -/
  f3 : w.route = some .resolution
  /-- [s54] 원문: "이의를 제출하도록 각 공고한 다음" -/
  f4 : w.publicNotice = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    respondent := some .recipient
    splitOn := some 20030711
    route := some .resolution
    publicNotice := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C2005Na1484
