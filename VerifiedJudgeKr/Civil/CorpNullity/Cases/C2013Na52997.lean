import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 서울중앙지방법원 2014-08-26 선고 2013나52997 (구상금)

원문: precedent-kr `민사/하급심/서울중앙지방법원_2014-08-26_2013나52997.md` (sha256 `7297c1a5c53fcfe7…`).
문장 대장: `docs/corpnull429/ledger/2013나52997.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2013Na52997

namespace I1

/-!
## 쟁점 2013나52997-1 — hold-out(사후 검증)

법원의 결론: 분할 전 채무를 갚을 책임이 없다
[s79] 원문: "구상금채무에 관하여 부진정연대책임을 부담하지 않는다고 할 것이다"

**미증명** (no_facts): 순환: 구상금채무를 낳은 계약이 분할합병 전의 제1신용보증약정(2006. 2. 23.)인지 분할합병 뒤의 제2신용보증약정(2011. 2. 17.)인지가 바로 다툰 점이다. 법원은 여러 사정을 종합해 제2약정이라고 평가했다(s78). 제2약정의 날을 basisOn으로 받으면 그 결론을 전제로 받는 것이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s54] 원문: "소외 회사의 정보통신공사업(등록번호 제110878호) 부문을 다른 영업 부문과 분할하여 이를 피고에게 합병시키되" -/
  f1 : w.respondent = some .recipient
  /-- [s63] 원문: "피고는 2010. 3. 10. 각 이 사건 분할합병등기를 마쳤다" -/
  f2 : w.splitOn = some 20100310
  /-- [s51] 원문: "2012. 6. 25.(갑 제5호증의 ‘2011. 6. 25.’는 ‘2012. 6. 25.’의 오기로 보인다) 국민은행에 258,590,190원을 대위변제" -/
  f3 : w.debtOn = some 20120625

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    respondent := some .recipient
    splitOn := some 20100310
    debtOn := some 20120625 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2013나52997-2 — hold-out(사후 검증)

법원의 결론: 분할 전 채무를 갚을 책임이 있다
[s92] 원문: "소외 회사와 피고는 이 사건 제1대출금채무에 관하여 부진정연대책임을 부담한다고 보아야 한다"

**미증명** (no_facts): 순환: 국민은행이 회사가 알고 있는 채권자인지는 책임을 가르는 점인데, 판결문은 "알고 있는 채권자로 봄이 타당한데"라는 평가로만 말한다(s92). 장부 등으로 알려져 있었다는 인정사실은 없다. 예측하지 못한 손해의 우려가 없는 경우(noSurprise)가 아니라는 말도 없다. 분할 전 채무이고, 알고 있는 채권자라면 채권자보호절차를 지키지 못한 것이라는 조건부 명제만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s54] 원문: "소외 회사의 정보통신공사업(등록번호 제110878호) 부문을 다른 영업 부문과 분할하여 이를 피고에게 합병시키되" -/
  f1 : w.respondent = some .recipient
  /-- [s23] 원문: "2006. 2. 24. 국민은행으로부터 대출과목을 기업일반자금대출로 하고, 변제기를 2007. 2. 23.로 하여 300,000,000원을 대출" -/
  f2 : w.debtOn = some 20060224
  /-- [s63] 원문: "피고는 2010. 3. 10. 각 이 사건 분할합병등기를 마쳤다" -/
  f3 : w.splitOn = some 20100310
  /-- [s57] 원문: "이 사건 분할합병계약서에 대하여 주주총회의 특별결의에 의한 승인을 받았다" -/
  f4 : w.route = some .resolution
  /-- [s55] 원문: "소외 회사의 정보통신공사업 부문과 관련된 채무만을 포괄적으로 승계하고, 소외 회사의 그 밖의 기존채무에 대하여는 연대책임을 부담하지 않는다" -/
  f5 : w.clause = some .contributed
  /-- [s58] 원문: "매일경제신문에 다음과 같은 내용의 이 사건 분할합병에 관한 공고를 하였다" -/
  f6 : w.publicNotice = some true
  /-- [s64] 원문: "채권자에 대한 개별적인 최고절차는 거치지 않았다" -/
  f7 : w.individualNotice = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : PreSplit w ∧ (Known w → ¬ NoticeOk w) := by
  refine ⟨Or.inr (Or.inr (Or.inl ⟨_, _, hf.f2, hf.f3, by decide⟩)), fun hk hn => ?_⟩
  have h := hn.2 hk
  rw [hf.f7] at h
  cases h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    respondent := some .recipient
    debtOn := some 20060224
    splitOn := some 20100310
    route := some .resolution
    clause := some .contributed
    publicNotice := some true
    individualNotice := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C2013Na52997
