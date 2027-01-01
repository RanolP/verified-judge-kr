import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1983-06-14 선고 81누206 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-06-14_81누206.md` (sha256 `0568d93726a15d8c…`).
문장 대장: `docs/pit88/ledger/81누206.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C81Nu206

namespace I1

/-!
## 쟁점 81누206-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s23] 원문: "원고는 사실상의 소유권을 양도한 것이 아니라 매수인의 권리나 부동산을 취득할 수 있는 권리"

이 판결이 스스로 세운 법리로 증명함: buyer_position
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1977.12.12" -/
  f1 : w.date = some 19771212
  /-- [s23] 원문: "1차 중도금 6,691,500원을 지급한 상태에서 이를 다시 소외 박성곤 등에게 매도하였다는 것" -/
  f2 : w.asset = some .buyerPosition
  /-- [s23] 원문: "대금 22,305,000원에 매수" -/
  f3 : w.priceDue = some 22305000
  /-- [s23] 원문: "계약금 2,230,500원과 1차 중도금 6,691,500원을 지급한 상태" -/
  f4 : w.pricePaid = some 8922000

theorem holding (w : World) (hf : Findings w) : ¬ Transfer w := by
  intro h; have h1 := h.1.1; simp only [InScope, hf.f2] at h1
  rcases h1 with ⟨_, hn⟩ | ⟨d, hd, h2⟩
  · exact hn ⟨_, _, hf.f3, hf.f4, by omega⟩
  · simp [hf.f1] at hd; rcases h2 with h2 | ⟨_, h2⟩ <;> omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    date := some 19771212
    asset := some .buyerPosition
    priceDue := some 22305000
    pricePaid := some 8922000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C81Nu206
