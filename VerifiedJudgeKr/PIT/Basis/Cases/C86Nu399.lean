import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1987-03-10 선고 86누399 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-03-10_86누399.md` (sha256 `78c53a8b4a92b388…`).
문장 대장: `docs/pit96/ledger/86누399.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C86Nu399

namespace I2

/-!
## 쟁점 86누399-2 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s21] 원문: "원고의 취득가액과 양도가액을 위 인정과 같은 실지거래가액에 의하여 평가한 후 그 양도차익을 산정한 조치는 정당하고"

**미증명** (no_facts): Unlawful w는 과세관청이 쓴 기준(w.assessed)에 따라 갈리는데, 판례내용에 피고가 기준시가(시가표준액)로 과세했다는 구절이 없다(s18은 '과세처분당시 실지거래가액을 알 수 없었다 하여도 … 시가표준액에 의할 것이 아니므로'라는 일반론이고, 처분 내용은 대장에 없는 판시사항에만 있다). 실지거래가액 원칙 시기(1975. 2. 10. 양도)이고 실지양도가액·실지취득가액이 모두 확인된다는 점은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "등기가 경료된 1979.7.26이 아니라 대금지급일인 1975.2.10로 보아야 할 것인바" -/
  f1 : w.transferDate = some 19750210
  /-- [s9] 원문: "1975.1.10 소외 홍정웅에게 대금 800,000원에 양도하고" -/
  f2 : w.transferPrice = some 800000
  /-- [s9] 원문: "원고가 1969.10.10 소외 이옥례로부터 대금 750,000원에 매수하여" -/
  f3 : w.acqPrice = some 750000
  /-- [s9] 원문: "이 사건 부동산" -/
  f4 : w.asset = .realty
  /-- [s9] 원문: "소외 홍정웅에게 대금 800,000원에 양도하고" -/
  f5 : w.transferredTo = .individual
  /-- [s9] 원문: "소외 이옥례로부터 대금 750,000원에 매수하여" -/
  f6 : w.acquiredFrom = .individual

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OldActualEra w ∧ Found w := by
  exact ⟨by simp [OldActualEra, LawLacks, Lacks, hf.f1], ⟨_, hf.f2⟩, ⟨_, hf.f3⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19750210
    transferPrice := some 800000
    acqPrice := some 750000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Basis.Cases.C86Nu399
