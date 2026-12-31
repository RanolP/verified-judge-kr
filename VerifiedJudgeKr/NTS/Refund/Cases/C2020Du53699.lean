import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2021-04-08 선고 2020두53699 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2021-04-08_2020두53699.md` (sha256 `606c0f1fe0293e07…`).
문장 대장: `docs/nts45/ledger/2020두53699.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2020Du53699

namespace I1

/-!
## 쟁점 2020두53699-1 — 검증용(사후 검증)

법원의 결론: 경정청구가 적법하지 않다(쟁점이 된 요건을 갖추지 못했다)
[s22] 원문: "이는 국세기본법 제45조의2 제2항, 국세기본법 시행령 제25조의2에서 정한 후발적 경정청구사유에 해당한다고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: surety_recourse
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "물상보증인인 원고가 담보로 제공한 이 사건 토지가 경매절차에서 매각된 다음 채무자 주식회사 마아테크놀러지의 파산으로" -/
  f1 : w.event = .suretyDebtorBankrupt
  /-- [s21] 원문: "2020. 6. 30. 파산이 선고되었다" -/
  f2 : w.eventDate = some 20200630
  /-- [s20] 원문: "2017. 10. 31. 원고에 대하여 2016년 귀속 양도소득세 804,929,460원을 부과하는 이 사건 처분을 하였다" -/
  f3 : w.determined = true
  /-- [s20] 원문: "2016년 귀속 양도소득세" -/
  f4 : w.taxYear = some 2016

theorem holding (w : World) (hf : Findings w) : ¬ SubsequentOk w := by
  exact not_subsequent_of_not_ground w (by simp [Ground, hf.f1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := .suretyDebtorBankrupt
    eventDate := some 20200630
    determined := true
    taxYear := some 2016 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2020Du53699
