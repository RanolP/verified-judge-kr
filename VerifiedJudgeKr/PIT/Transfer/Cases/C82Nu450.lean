import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1983-05-10 선고 82누450 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-05-10_82누450.md` (sha256 `0a08e79cf35ab3a0…`).
문장 대장: `docs/pit88/ledger/82누450.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C82Nu450

namespace I1

/-!
## 쟁점 82누450-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s19] 원문: "본건 과세처분을 위법하다고 단정한 원심판결의 조치는 정당"

이 판결이 스스로 세운 법리로 증명함: buyer_position
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1977.8.12" -/
  f1 : w.date = some 19770812
  /-- [s9] 원문: "원고등 6인의 매수인으로서의 권리의무를 양도하되" -/
  f2 : w.asset = some .buyerPosition
  /-- [s9] 원문: "매매대금 290,000,000원" -/
  f3 : w.priceDue = some 290000000
  /-- [s9] 원문: "합계 금 67,873,876원만을 매도인인 주식회사 서울신탁은행에서 지급한 상태" -/
  f4 : w.pricePaid = some 67873876

theorem holding (w : World) (hf : Findings w) : ¬ Transfer w := by
  intro h; have h1 := h.1.1; simp only [InScope, hf.f2] at h1
  rcases h1 with ⟨_, hn⟩ | ⟨d, hd, h2⟩
  · exact hn ⟨_, _, hf.f3, hf.f4, by omega⟩
  · simp [hf.f1] at hd; rcases h2 with h2 | ⟨_, h2⟩ <;> omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    date := some 19770812
    asset := some .buyerPosition
    priceDue := some 290000000
    pricePaid := some 67873876 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C82Nu450
