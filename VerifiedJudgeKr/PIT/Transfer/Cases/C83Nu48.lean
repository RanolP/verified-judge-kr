import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1983-05-10 선고 83누48 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-05-10_83누48.md` (sha256 `244e6389ab9af16a…`).
문장 대장: `docs/pit88/ledger/83누48.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C83Nu48

namespace I1

/-!
## 쟁점 83누48-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s16] 원문: "과세처분을 취소한 조치는 정당"

이 판결이 스스로 세운 법리로 증명함: buyer_position
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 부동산을 대금 290,000,000원에 매수" -/
  f1 : w.unbuiltBuildingRight = false
  /-- [s15] 원문: "위 매수인의 권리의무를 소외 주식회사 한양주택에 양도" -/
  f2 : w.asset = some .buyerPosition
  /-- [s15] 원문: "대금 290,000,000원에 매수" -/
  f3 : w.priceDue = some 290000000
  /-- [s15] 원문: "도합 67,873,876원을 지급한 상태" -/
  f4 : w.pricePaid = some 67873876

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "이 사건 당시 시행되던 소득세법시행령(1978.12.30 공포 대통령령 제9229호로 개정되기 전의 시행령)" -/
  a1 : ∃ d, w.date = some d ∧ d < 19790101

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Transfer w := by
  intro h; have h1 := h.1.1; simp only [InScope, hf.f2] at h1
  rcases h1 with ⟨_, hn⟩ | ⟨d, hd, h2⟩
  · exact hn ⟨_, _, hf.f3, hf.f4, by omega⟩
  · obtain ⟨e, he, hlt⟩ := ha.a1; rw [he] at hd; cases hd; rcases h2 with h2 | ⟨h3, _⟩
    · omega
    · simp [hf.f1] at h3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    unbuiltBuildingRight := false
    asset := some .buyerPosition
    priceDue := some 290000000
    pricePaid := some 67873876
    date := some 19780101 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C83Nu48
