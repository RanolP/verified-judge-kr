import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2002-11-08 선고 2001다51725 (구상금)

원문: precedent-kr `민사/대법원/대법원_2002-11-08_2001다51725.md` (sha256 `ae4f5a28bbbafc06…`).
문장 대장: `docs/lease3/ledger/2001다51725.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2001Da51725

namespace I1

/-!
## 쟁점 2001다51725-1 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s18] 원문: "원심의 이 부분 판단은 위 법리에 따른 것으로 정당하고"

**미증명** (no_facts): 대법원이 이 쟁점에서 수긍한 것은 전세권설정계약서가 첨부된 등기필증의 접수인이 임대차계약증서의 확정일자에 해당한다는 판단뿐이다. PriRequisites를 끌어내려면 근저당권설정등기일(1997. 10. 16.) 전에 대항요건을 갖췄어야 하는데, 주민등록 전입일(1996. 10. 22.)만 있고 주택을 인도받은(입주한) 날을 말하는 구절이 없다. 확정일자의 날짜도 판단 구절(s15)에는 없고 접수인 날짜(s10: 1994. 4. 15.)로만 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "소외 2가 1994. 4. 5. 그 일부를 소외 1로부터 임차보증금 57,500,000원으로 임차한 후" -/
  f1 : w.leased = true
  /-- [s9] 원문: "임차보증금 57,500,000원으로 임차한 후" -/
  f3 : w.deposit = some 57500000
  /-- [s9] 원문: "원래 이 사건 주택은 소외 2가 1994. 4. 5. 그 일부를 소외 1로부터" -/
  f2 : w.premises = .dwelling
  /-- [s11] 원문: "1996. 10. 22. 이 사건 주택으로 주민등록을 전입하였다" -/
  f4 : w.registered = some 19961022
  /-- [s13] 원문: "3순위 근저당권자인 피고에게" -/
  f5 : w.rival = .secured
  /-- [s8] 원문: "피고는 1997. 10. 16. 이 사건 대지 및 지상 건물(이하 '이 사건 주택'이라 한다)에 관하여 소유자이던 소외 1(제1심판결의 소외 1은 오기임)를 채무자, 채권최고액을 금 69,000,000원으로 한 근저당권설정등기를 하였다가" -/
  f6 : w.rivalDate = some 19971016

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "그 등기필증에 찍힌 접수인은 민법 부칙 제3조 제4항 후단에 의한 확정일자이므로" -/
  a1 : ∃ f : Nat, w.fixedDate = some f

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 57500000
    registered := some 19961022
    rival := .secured
    rivalDate := some 19971016
    fixedDate := some 19940415 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2001다51725-2 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s20] 원문: "우선변제권을 포기한 것으로 처리된 위 임차인은 낙찰대금에서 그 보증금을 우선변제 받을 수 없고"

**미증명** (rule_gap): 법원이 우선변제를 부정한 이유는 임차인이 배당요구신청서에 확정일자가 없다고 밝혀 우선변제권의 행사를 포기한 것으로 처리되었고 적법한 배당요구가 없었다는 것이다. 배당요구와 우선변제권 행사의 포기는 이 영역의 규칙(Priority, PriDefeated)에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "소외 2가 1994. 4. 5. 그 일부를 소외 1로부터 임차보증금 57,500,000원으로 임차한 후" -/
  f1 : w.leased = true
  /-- [s12] 원문: "임차보증금 60,500,000원 전액에 대하여 배당신청을 하면서" -/
  f3 : w.deposit = some 60500000
  /-- [s9] 원문: "원래 이 사건 주택은 소외 2가 1994. 4. 5. 그 일부를 소외 1로부터" -/
  f2 : w.premises = .dwelling
  /-- [s11] 원문: "1996. 10. 22. 이 사건 주택으로 주민등록을 전입하였다" -/
  f4 : w.registered = some 19961022
  /-- [s13] 원문: "3순위 근저당권자인 피고에게" -/
  f5 : w.rival = .secured
  /-- [s8] 원문: "피고는 1997. 10. 16. 이 사건 대지 및 지상 건물(이하 '이 사건 주택'이라 한다)에 관하여 소유자이던 소외 1(제1심판결의 소외 1은 오기임)를 채무자, 채권최고액을 금 69,000,000원으로 한 근저당권설정등기를 하였다가" -/
  f6 : w.rivalDate = some 19971016

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "그 등기필증에 찍힌 접수인은 민법 부칙 제3조 제4항 후단에 의한 확정일자이므로" -/
  a1 : ∃ f : Nat, w.fixedDate = some f

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 60500000
    registered := some 19961022
    rival := .secured
    rivalDate := some 19971016
    fixedDate := some 19940415 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Lease.Cases.C2001Da51725
