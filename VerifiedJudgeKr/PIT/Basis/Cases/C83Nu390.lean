import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1983-12-13 선고 83누390 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-12-13_83누390.md` (sha256 `4a1641364136e2e9…`).
문장 대장: `docs/pit96/ledger/83누390.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C83Nu390

namespace I1

/-!
## 쟁점 83누390-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s22] 원문: "이러한 규정취지에 비추어 이 사건 과세처분을 적법하다고 판단한 원심판결은 정당하다 할 것이고"

**미증명** (no_facts): 1975~1982년 양도분의 기준시가 과세가 적법하려면 실지거래가액이 확인되지 않아야 하는데(OldStandardGround의 Unclear), 판결문에는 '피고는 실지거래가액이 불분명한 경우라 보고'라는 과세관청이 본 내용만 있고 법원이 실지거래가액을 확인할 수 없다고 인정한 구절이 없다. 법원은 무신고와 시행령 제170조 제3항의 취지만으로 처분을 적법하다고 했다. 시기(1979. 9. 12. 양도, 법률 제3271호 전)와 무신고는 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1979.9.12소외 김용수에게 양도하고도" -/
  f1 : w.transferDate = some 19790912
  /-- [s12] 원문: "자산양도 차익예정신고 또는 과세표준확정신고를 하지 아니하였으므로" -/
  f2 : w.prelim = .none
  /-- [s12] 원문: "자산양도 차익예정신고 또는 과세표준확정신고를 하지 아니하였으므로" -/
  f3 : w.final = .none
  /-- [s12] 원문: "기준시가에 의거 양도차익을 산출한 후 필요경비를 공제하고 이 사건 과세처분을 하였다" -/
  f4 : w.assessed = .standard
  /-- [s9] 원문: "진주시 상대동 298의 49대 156평 1홉중 101평 1홉을 매수하여" -/
  f5 : w.asset = .realty
  /-- [s9] 원문: "소외 신주철로부터" -/
  f6 : w.acquiredFrom = .individual
  /-- [s9] 원문: "소외 김용수에게 양도" -/
  f7 : w.transferredTo = .individual
  /-- [m1] 원문: "구 소득세법(1978.12.5 법률 제3098호) 제23조" -/
  f8 : w.lawAsOf = some 3098

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OldActualEra w ∧ Law1975 w ∧ NoFiling w := by
  refine ⟨?_, ?_, hf.f2, hf.f3⟩
  · simp [OldActualEra, LawLacks, Lacks, hf.f1]
  · simp [Law1975, LawLacks, Lacks, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19790912
    lawAsOf := some 3098 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C83Nu390
