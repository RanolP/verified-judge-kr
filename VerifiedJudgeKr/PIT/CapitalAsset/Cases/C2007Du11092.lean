import VerifiedJudgeKr.PIT.CapitalAsset.Rules

/-!
# 대법원 2010-04-29 선고 2007두11092 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-04-29_2007두11092.md` (sha256 `b49e0d731c5d3e37…`).
문장 대장: `docs/pit94/ledger/2007두11092.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.CapitalAsset.Cases.C2007Du11092

namespace I1

/-!
## 쟁점 2007두11092-1 — 보정용

법원의 결론: 결론을 내지 않았다(파기환송 등)
[s12] 원문: "원심판결을 파기하고, 사건을 다시 심리·판단하게 하기 위하여 원심법원에 환송"

**미증명** (court_undetermined): 법원은 대차주식 10,000주를 원고 소유에서 빼야 한다고만 판단하고 파기환송했다. 남은 주식의 시가총액이 100억 원 이상인지(대주주 여부)는 판단하지 않았다. 대차주식이 소유 주식에 들지 않는다는 부분만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2000. 12. 29. 법률 제6292호로 개정되기 전의 것) 제94조 제4호" -/
  f1 : w.lawBefore = some 6292
  /-- [s9] 원문: "원고는 2000. 12. 31. 주식회사 새롬기술(이하 ‘새롬기술’이라 한다)이 발행한 주식 50,233주를 협회중개시장을 통하여 양도한 사실" -/
  f2 : w.transferDate = some 20001231
  /-- [s9] 원문: "발행한 주식 50,233주를 협회중개시장을 통하여 양도한 사실" -/
  f3 : w.asset = some .shares
  /-- [s9] 원문: "발행한 주식 50,233주를 협회중개시장을 통하여 양도한 사실" -/
  f4 : w.offMarket = some false
  /-- [s9] 원문: "대차기간(1999. 9. 20.부터 2000. 3. 20.까지)" -/
  f5 : w.lentFrom = some 19990920
  /-- [s9] 원문: "대차기간(1999. 9. 20.부터 2000. 3. 20.까지)" -/
  f6 : w.lentTo = some 20000320

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ LentSharesCounted w := by
  intro h
  exact h ⟨19990920, 20000320, hf.f5, hf.f6, by decide, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6292
    transferDate := some 20001231
    asset := some .shares
    offMarket := some false
    lentFrom := some 19990920
    lentTo := some 20000320 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.CapitalAsset.Cases.C2007Du11092
