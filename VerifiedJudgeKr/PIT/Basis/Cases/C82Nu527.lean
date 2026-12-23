import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1983-08-23 선고 82누527 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-08-23_82누527.md` (sha256 `f31290d1083c53d6…`).
문장 대장: `docs/pit96/ledger/82누527.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C82Nu527

namespace I2

/-!
## 쟁점 82누527-2 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s26] 원문: "그 기준시가에 의하여 양도가액과 취득가액을 평가한 후 이 사건 양도소득세와 방위세를 부가한 처분은 적법하다고 판단하고 있는바, 기록에 의하여 살펴보면 원심의 위 조치는 정당하고"

**미증명** (no_facts): 1975~1982년 양도분의 기준시가 과세가 적법하려면 실지거래가액이 확인되지 않아야 하는데(OldStandardGround의 Unclear), 판결문에는 '피고가 … 그 실지거래가액이 불분명한 것으로 보아'라는 과세관청이 본 내용만 있고 법원이 실지거래가액을 확인할 수 없다고 인정한 구절이 없다. 원심이 확정한 사실은 무신고와 이의신청절차에서 매매계약서 사본 등의 제시 요구에 불응했다는 것이다(뒤의 것은 옮길 어휘가 없다). 시기(1979년 양도, 법률 제3271호 전)와 무신고는 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "1979.6.경 소외 정호열에게 양도하였음에도" -/
  f1 : ∃ d, w.transferDate = some d ∧ 19790101 ≤ d ∧ d ≤ 19791231
  /-- [s26] 원문: "자산양도차익의 예정신고나 과세표준확정신고를 한 바 없고" -/
  f2 : w.prelim = .none
  /-- [s26] 원문: "자산양도차익의 예정신고나 과세표준확정신고를 한 바 없고" -/
  f3 : w.final = .none
  /-- [s26] 원문: "그 기준시가에 의하여 양도가액과 취득가액을 평가한 후 이 사건 양도소득세와 방위세를 부가한 처분" -/
  f4 : w.assessed = .standard
  /-- [s26] 원문: "이 사건 부동산을 매수하고" -/
  f5 : w.asset = .realty
  /-- [s26] 원문: "소외 정호열에게 양도" -/
  f6 : w.transferredTo = .individual
  /-- [m5] 원문: "구 소득세법(1979.8.14 법 제3168호로 개정되기 전의 법률) 제23조" -/
  f7 : w.lawBefore = some 3168

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OldActualEra w ∧ Law1975 w ∧ NoFiling w := by
  obtain ⟨d, hd, h1, h2⟩ := hf.f1
  refine ⟨?_, ?_, hf.f2, hf.f3⟩
  · simp only [OldActualEra, LawLacks, Lacks, hd]; omega
  · simp only [Law1975, LawLacks, Lacks, hd]; omega

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19790615
    lawBefore := some 3168 }

theorem consistent : Findings model := by
  exact ⟨⟨19790615, rfl, by decide, by decide⟩, rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Basis.Cases.C82Nu527
