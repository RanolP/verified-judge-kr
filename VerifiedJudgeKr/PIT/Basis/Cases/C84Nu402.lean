import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1984-10-10 선고 84누402 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-10-10_84누402.md` (sha256 `bae493df3ace7699…`).
문장 대장: `docs/pit96/ledger/84누402.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C84Nu402

namespace I1

/-!
## 쟁점 84누402-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s15] 원문: "피고가 위 토지의 취득가액이 불분명한 경우로 보아 기준시가에 따라 그 취득가액을 산정하여 세액을 산출부과한 이 사건 처분을 위법하다고 판단한 조치는 위에서 본 법리에 따른 것으로서 정당하고"

**미증명** (rule_gap): 법원의 이유는 증여로 취득한 자산의 실지취득가액은 증여 당시의 정상가액이고(구 시행령 제94조·제86조 제1항 제3호) 그것이 인근 토지의 매매사례로 3,120,000원으로 인정되므로 취득가액이 불분명한 경우가 아니라는 것이다. 규칙에는 증여 취득 자산의 정상가액을 실지취득가액으로 보는 법리가 없고(rules_notes '규칙에 없는 것'), 정상가액을 담는 어휘도 없어 w.acqPrice로 옮기지 않았다. 또 판결문은 양도가액 쪽을 과세관청이 무엇으로 산정했는지 적지 않아 w.assessed가 기준시가인지 혼합인지 정해지지 않고, 매도대금 8,000,000원은 이 사건 토지 도합 80평의 것이어서 제1토지(24평)의 실지양도가액으로 옮기지 못했다. 실지거래가액 원칙 시기(법률 제3271호 개정 전)라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.transferDate = none
  /-- [m1] 원문: "구 소득세법 (1980.12.13 법률 제3271호로 개정되기 전의 것) 제45조" -/
  f2 : w.lawBefore = some 3271
  /-- [s15] 원문: "이 사건 제1토지인 서울 서대문구 수색동 104의 4, 대 24평" -/
  f3 : w.asset = .realty
  /-- [s15] 원문: "원고가 위 토지를 증여받아 취득한 1977.3.10" -/
  f4 : w.acqDate = some 19770310
  /-- [s15] 원문: "피고가 위 토지의 취득가액이 불분명한 경우로 보아 기준시가에 따라 그 취득가액을 산정하여 세액을 산출부과한 이 사건 처분" -/
  f5 : w.assessed ≠ .actual
  /-- [s17] 원문: "소외 서부흥업주식회사에 금 8,000,000원에 매도하였고" -/
  f6 : w.transferredTo = .corporation

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OldActualEra w ∧ Law1975 w := by
  constructor <;> simp [OldActualEra, Law1975, LawLacks, Lacks, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 3271
    acqDate := some 19770310
    transferredTo := .corporation }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C84Nu402
