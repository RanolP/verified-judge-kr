import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1985-02-13 선고 84누533 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-02-13_84누533.md` (sha256 `b7fbff9f08f05c77…`).
문장 대장: `docs/pit88/ledger/84누533.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C84Nu533

namespace I1

/-!
## 쟁점 84누533-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s11] 원문: "그 소유권을 양도한 것이 아니라 매수인의 지위를 양도한 것에 지나지 아니하여 양도소득세의 과세대상이 될 수 없고"

이 판결이 스스로 세운 법리로 증명함: buyer_position, paid_part
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "1977.5.18" -/
  f1 : w.date = some 19770518
  /-- [s10] 원문: "이 사건부동산에 관한 매매계약상의 권리의무(매수인의 지위)를 위 소외 회사에 양도" -/
  f2 : w.asset = some .buyerPosition
  /-- [s10] 원문: "금 23,100,000원에 매수" -/
  f3 : w.priceDue = some 23100000
  /-- [s10] 원문: "매매대금중 1976.9.29까지 계금 12,720,000원을 지급하였는데 원고는 그 뒤 매매잔대금을 지급할 형편이 되지 못하였을 뿐만 아니라" -/
  f4 : w.pricePaid = some 12720000

theorem holding (w : World) (hf : Findings w) : ¬ Transfer w := by
  intro h; have h1 := h.1.1; simp only [InScope, hf.f2] at h1
  rcases h1 with ⟨_, hn⟩ | ⟨d, hd, h2⟩
  · exact hn ⟨_, _, hf.f3, hf.f4, by omega⟩
  · simp [hf.f1] at hd; rcases h2 with h2 | ⟨_, h2⟩ <;> omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    date := some 19770518
    asset := some .buyerPosition
    priceDue := some 23100000
    pricePaid := some 12720000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C84Nu533
