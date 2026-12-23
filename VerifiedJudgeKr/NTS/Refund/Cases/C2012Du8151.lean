import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2012-08-23 선고 2012두8151 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-08-23_2012두8151.md` (sha256 `dc4a83554c3a39f7…`).
문장 대장: `docs/nts45/ledger/2012두8151.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2012Du8151

namespace I1

/-!
## 쟁점 2012두8151-1 — 보정용

법원의 결론: 경정청구가 적법하지 않다(쟁점이 된 요건을 갖추지 못했다)
[s18] 원문: "위와 같이 명의신탁이 취소되었다는 사유가 구 국세기본법 제45조의2 제2항이 정한 후발적 경정청구사유에 해당한다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: fraud_revocation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "사해행위취소의 소를 제기하였고, 위 사건에서 2009. 5. 29. "원고와 소외 2가 2007. 4. 16. 이 사건 주식에 관하여 체결한 양도계약을 취소하고, 원고는 소외 2에게 위 주식양도계약의 취소를 원인으로 하는 주식명의개서절차를 이행하라"는 판결이 선고되어 확정됨에 따라" -/
  f1 : w.event = .ruling .fraudRevocation
  /-- [s15] 원문: "이 사건 주식에 대하여 이 사건 법률조항 본문을 적용하여 증여세 130,969,480원을 결정·고지하였다" -/
  f2 : w.levy = .nominalTrustGift
  /-- [s15] 원문: "2008. 6. 2. 원고에게 이 사건 주식에 대하여 이 사건 법률조항 본문을 적용하여 증여세 130,969,480원을 결정·고지하였다" -/
  f3 : w.determined = true
  /-- [s17] 원문: "원고는 2009. 7. 27. 피고에게 위 판결에 따라 이 사건 주식에 관한 양도계약이 취소되었음을 이유로 구 국세기본법 제45조의2 제2항에 근거하여 위 증여세 부과처분을 을 취소하여 달라는 후발적 경정청구를 하였으나" -/
  f4 : w.claimDate = some 20090727

theorem holding (w : World) (hf : Findings w) : ¬ SubsequentOk w := by
  apply not_subsequent_of_not_ground
  intro hg
  simp only [Ground, hf.f1, hf.f2] at hg

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := .ruling .fraudRevocation
    levy := .nominalTrustGift
    determined := true
    claimDate := some 20090727 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2012Du8151
