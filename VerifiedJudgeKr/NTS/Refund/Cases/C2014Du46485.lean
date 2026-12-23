import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2020-11-26 선고 2014두46485 (경정청구거부처분취소[사해행위로 취득한 재산이 상속된 이후 사해행위가 취소되었을 때 상속세 납세의무의 소멸 여부])

원문: precedent-kr `세무/대법원/대법원_2020-11-26_2014두46485.md` (sha256 `25d771c3f83bda0a…`).
문장 대장: `docs/nts45/ledger/2014두46485.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2014Du46485

namespace I1

/-!
## 쟁점 2014두46485-1 — 검증용(사후 검증)

법원의 결론: 경정청구가 적법하지 않다(쟁점이 된 요건을 갖추지 못했다)
[s11] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이 후발적 경정청구 사유에 관한 법리 등을 오해한 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: fraud_revocation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "신용보증기금이나 주식회사 신한은행의 사해행위취소 판결에 의하여 그 증여계약이 취소되고" -/
  f1 : w.event = .ruling .fraudRevocation
  /-- [s10] 원문: "이 사건 토지를 증여받은 소외인이 사망하여 이 사건 토지를 상속재산으로 한 상속개시가 이루어진 이상" -/
  f2 : w.levy = .inheritanceOfGift
  /-- [s10] 원문: "이 사건 토지를 상속재산에 포함하여 이루어진 상속세 부과처분" -/
  f3 : w.determined = true

theorem holding (w : World) (hf : Findings w) : ¬ SubsequentOk w := by
  have _ := hf.f3
  apply not_subsequent_of_not_ground
  intro hg
  simp [Ground, hf.f1, hf.f2] at hg

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := .ruling .fraudRevocation
    levy := .inheritanceOfGift
    determined := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2014Du46485
