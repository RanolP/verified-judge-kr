import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 1988-12-20 선고 87누836 (재산세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-12-20_87누836.md` (sha256 `c16b62499004d3a7…`).
문장 대장: `docs/acq10/ledger/87누836.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C87Nu836

namespace I1

/-!
## 쟁점 87누836-1 — hold-out(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 위법하다
[s19] 원문: "그 설시이유는 수긍할 수 있는 것이며"

**미증명** (no_facts): 판결문에 구법 표기(제n호로 개정되기 전의 것)도 취득일도 없어, 목표 ActualBarredOn w .deed가 요구하는 OldRegime(2023년 전 체계의 법이 적용됨)을 끌어낼 수 없다. 1989. 1. 1.부터의 조문은 국가·지방자치단체에 제출된 매매계약서·신고서 또는 법인 서명날인 계약서를 증서로 보는데 그 요건에 관한 문장도 없다. 처분이 사실상의 취득가격(도급금액)을 과세표준으로 삼았고, 1989년 전 법이 적용되면 공사도급계약서로는 증서 사유가 충족되지 않는다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s7] 원문: "도급계약금액에서 비과세대상을 제외한 금액을 과세표준으로 하여" -/
  f3 : w.basis = some .actual
  /-- [s18] 원문: "피고가 현대건설주식회사 제출의 공사도급계약서 기재의 도급금액을 기준으로 과세표준가격을 산정하고" -/
  f4 : w.deed = some .contract
  /-- [s7] 원문: "원고가 건물을 신축할 당시" -/
  f5 : w.cause = some .construction
  /-- [s7] 원문: "원고의 취득세와 방위세의 자진신고납부를 부인하고" -/
  f6 : w.filed = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "공사도급계약서는 포함되지 아니한다고 해석하고" -/
  a1 : ¬ w.oldDecreeDoc

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.basis = some .actual ∧ (lawOff w 4028 19890101 → ¬ GroundMet w .deed) := by
  refine ⟨hf.f3, ?_⟩
  intro old h
  simp only [GroundMet] at h
  rw [hf.f4] at h
  rcases h with ⟨_, _, h, _⟩ | ⟨_, _, _, h, _⟩ | ⟨new, _⟩
  · exact absurd h (by decide)
  · exact ha.a1 h
  · simp only [lawOn, lawOff, hf.f1] at old new
    exact Nat.not_lt.mpr new old

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .actual
    deed := some .contract
    cause := some .construction
    filed := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C87Nu836
