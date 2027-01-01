import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2008-07-10 선고 2006두1098 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-07-10_2006두1098.md` (sha256 `9b2c6ec91442be57…`).
문장 대장: `docs/cit19/ledger/2006두1098.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2006Du1098

namespace I1

/-!
## 쟁점 2006두1098-1 — 보정용

법원의 결론: 손금에 산입하지 않는다
[s17] 원문: "위와 같은 원심의 판단은 정당하고"

**미증명** (rule_gap): 접대비 여부를 가르는 '친목을 두텁게 하여 거래관계를 원활히 한다'는 목적 판단은 접대비 정의의 요건 그대로다. 이를 전제로 받으면 다툼이 된 성격 규정을 받는 것이고, 인정사실에서 그 목적을 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "원고와 거래가 있는 모든 지국 및 그 직원들" -/
  f1 : w.toBusinessContacts = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "비용지출의 의도가 지국 직원들의 노고를 치하하고 사기를 진작하여 친목을 두텁게 함으로써 원고와의 거래관계를 보다 원활하게 진행하기 위한 데에 있는 점" -/
  a1 : w.aimGoodwill

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.toBusinessContacts = true := by
  exact hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    toBusinessContacts := true
    aimGoodwill := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2006두1098-2 — 보정용

법원의 결론: 손금에 산입하지 않는다
[s27] 원문: "위와 같은 원심의 판단은 정당하고"

**미증명** (rule_gap): '업무와 관련 없이 지급한 가지급금'인지가 다툼 자체인데 그 판단을 전제로 받았다. 선급금 명목·장기 미회수 같은 사정에서 업무무관성을 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "인쇄비 선급금 명목으로 이 사건 선급금 5억 원을 지급한 후 인쇄비로 대체하지 아니한 채 장기간 회수하지 아니한" -/
  f1 : w.advanceOutstanding = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s24] 원문: "특수관계에 있는 조광출판인쇄 주식회사" -/
  a1 : w.related
  /-- [s24] 원문: "원고의 업무와 관련 없이 지급한 가지급금" -/
  a2 : w.businessUnrelated

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.advanceOutstanding = true := by
  exact hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    advanceOutstanding := true
    related := True
    businessUnrelated := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2006두1098-3 — 보정용

법원의 결론: 손금에 산입한다
[s36] 원문: "따라서 원고의 이 사건 채권은 1995 사업연도의 대손금에 해당한다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: closed_debtor
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s36] 원문: "원고가 대손금으로 계상하여 손금처리한" -/
  f1 : w.writeOff = true
  /-- [s35] 원문: "사실상 연방여행사는 폐업 상태였으며" -/
  f2 : w.debtorClosed = true
  /-- [s35] 원문: "채권집행의 목적이 될 만한 아무런 자산도 가지고 있지 아니하였을 뿐만 아니라" -/
  f3 : w.debtorNoAssets = true
  /-- [s36] 원문: "원고가 배당받을 수 있는 여지가 없는 상황이었음을" -/
  f4 : w.noRecoveryFromSeizure = true
  /-- [s36] 원문: "1995 사업연도 당시에" -/
  f5 : w.oldLaw = true
  /-- [s34] 원문: "1995. 1.경 채무자인 연방여행사 주식회사(이하 ‘연방여행사’라 한다)는 부도가 나고" -/
  f6 : w.debtorClosedYear = some 1995
  /-- [s36] 원문: "대손금으로 계상하여 손금처리한 1995 사업연도" -/
  f7 : w.claimYear = some 1995

theorem holding (w : World) (hf : Findings w) : Deductible w := by
  exact .closedDebtor (fun h => h.2.2.2 (Or.inl hf.f5)) hf.f1 hf.f2 hf.f4 ⟨hf.f3, 1995, hf.f6, hf.f7⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    writeOff := true
    debtorClosed := true
    debtorNoAssets := true
    noRecoveryFromSeizure := true
    oldLaw := true
    debtorClosedYear := some 1995
    claimYear := some 1995 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT.Deduction.Cases.C2006Du1098
