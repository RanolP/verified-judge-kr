import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1984-11-13 선고 84누356 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-11-13_84누356.md` (sha256 `137c919ade29d0c7…`).
문장 대장: `docs/pit96/ledger/84누356.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C84Nu356

namespace I1

/-!
## 쟁점 84누356-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s9] 원문: "원심이 원고가 이건 토지를 취득하고 양도한 실지거래가액을 확인하고도 기준시가에 의하여 양도차익을 산정하고"

**미증명** (no_facts): Unlawful w는 과세관청이 쓴 기준(w.assessed)에 따라 갈리는데, 판결문에 피고가 이 사건에서 기준시가로 과세했다고 인정한 구절이 없다(s7·s9의 '기준시가에 의하여 … 산정'은 원심의 계산이고, s8의 '과세관청이 … 기준시가에 의하여 과세처분을 하였다 하더라도'는 일반 법리다). 실지거래가액 원칙 시기이고 취득·양도 실지거래가액이 모두 확인된다는 점은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "1979.9.1. 소외 2에게 금 7,650,000원에 매도하였음에도" -/
  f1 : ∃ d, w.transferDate = some d ∧ 19790101 ≤ d ∧ d ≤ 19791231
  /-- [s7] 원문: "1979.9.1. 소외 2에게 금 7,650,000원에 매도하였음에도" -/
  f2 : w.transferPrice = some 7650000
  /-- [s7] 원문: "1978.6.17. 소외 1로부터 원판시 이건 토지를 금 6,579,000원에 매수하였다가" -/
  f3 : w.acqPrice = some 6579000
  /-- [s7] 원문: "소득세법 소정의 자산양도차익예정신고나 과세표준확정신고를 하지 아니한 사실" -/
  f4 : w.prelim = .none
  /-- [s7] 원문: "소득세법 소정의 자산양도차익예정신고나 과세표준확정신고를 하지 아니한 사실" -/
  f5 : w.final = .none
  /-- [s7] 원문: "이건 토지" -/
  f6 : w.asset = .realty
  /-- [s7] 원문: "당시의 소득세법(1979.8.14 법률 제3168호) 제23조" -/
  f7 : w.lawAsOf = some 3168
  /-- [s7] 원문: "기준시가에 의하여 산정한 양도차익은 금 8,963,250원이 되나" -/
  f8 : w.standardGain = some 8963250

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OldActualEra w ∧ Found w := by
  obtain ⟨d, hd, h1, h2⟩ := hf.f1
  refine ⟨?_, ⟨_, hf.f2⟩, ⟨_, hf.f3⟩⟩
  simp only [OldActualEra, LawLacks, Lacks, hd]
  omega

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19790901
    transferPrice := some 7650000
    acqPrice := some 6579000
    lawAsOf := some 3168
    standardGain := some 8963250 }

theorem consistent : Findings model := by
  exact ⟨⟨19790901, rfl, by decide, by decide⟩, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C84Nu356
