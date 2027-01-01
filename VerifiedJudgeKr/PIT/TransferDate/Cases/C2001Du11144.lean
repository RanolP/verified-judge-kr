import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 2003-07-22 선고 2001두11144 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-07-22_2001두11144.md` (sha256 `67e2c6ac94d124a2…`).
문장 대장: `docs/pit98/ledger/2001두11144.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C2001Du11144

namespace I1

/-!
## 쟁점 2001두11144-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "원심판결에는 개정령 부칙 제5조에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있고"

**미증명** (court_undetermined): 대법원은 양도시기가 1994. 1. 1. 이후이므로 취득시기에도 개정령(제14083호) 제108조를 적용해야 한다는 법리만 판단하고, 취득거래가 장기할부조건인지와 취득시기가 어느 날인지는 정하지 않은 채("장기할부조건에 의한 계약이라고 본다면 … 반대로 … 아니라고 본다면 …") 파기환송했다. 처분이 전제한 취득시기를 말하는 구절도 없다. 첫 회 부불금을 실제로 받은 날(firstPart)은 약정일만 적혀 있어 옮기지 못했다. 지금 전제만으로 Timing w .payment 19940830은 나오지만(Timing.payment는 '장기할부가 아니다'를 요구하지 않는다) 법원이 정하지 않은 결론이라 세지 않았다. 대법원이 판단한 부분(개정령 적용)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제51조 제6항" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 23. 대통령령 제14447호로 개정되기 전의 것) 제53조 제1항 제3호" -/
  f2 : w.decreeBefore = some 14447
  /-- [s7] 원문: "그 취득시기에 관하여는" -/
  f3 : w.acquisition = true
  /-- [s7] 원문: "과세대상 토지의 양도시기가 개정령 시행 후인 1995. 4. 20.임이 분명" -/
  f4 : w.transferDate = some 19950420
  /-- [s7] 원문: "과세대상 토지" -/
  f5 : w.realEstate = true
  /-- [s7] 원문: "원고의 취득계약이 1992. 12. 14. 체결" -/
  f6 : w.contract = some 19921214
  /-- [s7] 원문: "계약금을 제외한 나머지 대금이 3회에 걸쳐" -/
  f7 : w.nInst = some 3
  /-- [s7] 원문: "3회에 걸쳐 1993. 6. 13.과 1993. 12. 13.과 1994. 6. 13.에 분할 지급되기로 약정" -/
  f8 : w.lastDue = some (.on 19940613)
  /-- [s7] 원문: "계약금을 제외한 나머지 대금이 3회에 걸쳐 1993. 6. 13.과" -/
  f9 : w.firstPartDue = some 19930613
  /-- [s7] 원문: "1994. 8. 30.에 완급" -/
  f10 : w.paid = some 19940830

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∀ d, Has w 14083 19940101 d := by
  intro d
  exact ⟨by simp [decreeAllows, hf.f2], Or.inr ⟨hf.f3, by simp [hf.f4]⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14447
    acquisition := true
    transferDate := some 19950420
    realEstate := true
    contract := some 19921214
    nInst := some 3
    lastDue := some (.on 19940613)
    firstPartDue := some 19930613
    paid := some 19940830 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C2001Du11144
