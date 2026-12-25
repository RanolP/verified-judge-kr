import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2021-01-14 선고 2020도8780 (명예훼손ㆍ정보통신망이용촉진및정보보호등에관한법률위반(명예훼손))

원문: precedent-kr `형사/대법원/대법원_2021-01-14_2020도8780.md` (sha256 `f9aa1b7695216d1e…`).
문장 대장: `docs/defamation/ledger/2020도8780.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2020Do8780

namespace I1

/-!
## 쟁점 2020도8780-1 — 검증용(사후 검증)

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s9] 원문: "관련 법리와 적법하게 채택한 증거에 비추어 살펴보면, 대안학교의 영어 교과를 담당하던 피고인이 교장인 피해자를 속이고 자신이 별도로 운영하는 교육 콘텐츠 제공 등 업체가 사용권이 있는 영어 교육 프로그램을 도입하면서 청구할 필요 없는 이용료를 학생들로부터 지급받은 문제 등으로 피해자와 대립하면서 학교 운영의 정상화나 학생의 학습권 보장 등의 목적이 아니라 본인의 이익을 추구할 목적으로 피해자를 비난하는 내용의 공소사실 기재 발언 게시행위를 하였다고 보여지는 이 사건에서, 같은 취지의 원심판단에 상고이유 주장과 같이 형법 제310조가 정한 ‘공공의 이익’,「정보통신망 이용촉진 및 정보보호 등에 관한 법률」제70조 제1항이 정한 ‘비방할 목적’에 관한 법리를 오해하거나 판단누락의 잘못 등이 없다."

**미증명** (no_facts): 발언 내용(피해자가 정신과를 다닌다), 대상(교장인 피해자), 비난하는 내용이라는 점과 공공의 이익 부정은 있다(s8·s9). 발언 상대·공연성과 고의를 말하는 구절이 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "학교 운영의 정상화나 학생의 학습권 보장 등의 목적이 아니라 본인의 이익을 추구할 목적으로" -/
  a1 : ¬ w.publicInterest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicInterest := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2020도8780-2 — 검증용(사후 검증)

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s9] 원문: "관련 법리와 적법하게 채택한 증거에 비추어 살펴보면, 대안학교의 영어 교과를 담당하던 피고인이 교장인 피해자를 속이고 자신이 별도로 운영하는 교육 콘텐츠 제공 등 업체가 사용권이 있는 영어 교육 프로그램을 도입하면서 청구할 필요 없는 이용료를 학생들로부터 지급받은 문제 등으로 피해자와 대립하면서 학교 운영의 정상화나 학생의 학습권 보장 등의 목적이 아니라 본인의 이익을 추구할 목적으로 피해자를 비난하는 내용의 공소사실 기재 발언 게시행위를 하였다고 보여지는 이 사건에서, 같은 취지의 원심판단에 상고이유 주장과 같이 형법 제310조가 정한 ‘공공의 이익’,「정보통신망 이용촉진 및 정보보호 등에 관한 법률」제70조 제1항이 정한 ‘비방할 목적’에 관한 법리를 오해하거나 판단누락의 잘못 등이 없다."

**미증명** (no_facts): 게시 글 내용(피해자의 학교 재산 횡령), 대상 피해자, 비난 목적과 공공의 이익 부정은 있다(s8·s9). 게시 매체·공개 범위와 고의를 말하는 구절이 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "학교 운영의 정상화나 학생의 학습권 보장 등의 목적이 아니라 본인의 이익을 추구할 목적으로" -/
  a1 : ¬ w.publicInterest
  /-- [s9] 원문: "본인의 이익을 추구할 목적으로 피해자를 비난하는 내용의 공소사실 기재 발언 게시행위를 하였다" -/
  a2 : w.slanderPurpose

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicInterest := False
    slanderPurpose := True }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DefamationLedger.Cases.C2020Do8780
