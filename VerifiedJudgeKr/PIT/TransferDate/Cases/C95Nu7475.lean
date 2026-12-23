import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 1996-01-23 선고 95누7475 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-01-23_95누7475.md` (sha256 `9b51f969e6f5596f…`).
문장 대장: `docs/pit98/ledger/95누7475.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C95Nu7475

namespace I1

/-!
## 쟁점 95누7475-1 — hold-out(사후 검증)

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 어긋난다(시기 판단에서 처분이 위법하다)
[s12] 원문: "이 사건 과세처분이 적법하다고 판단한 원심판결에는 양도시기에 관한 법리를 오해하여 판결결과에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: exchange
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제27조" -/
  f1 : w.lawBefore = some 4803
  /-- [m4] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제53조 제1항 제1호" -/
  f2 : w.decreeBefore = some 14467
  /-- [s12] 원문: "그 양도시기를 그 소유권이전등기 접수일로 보고" -/
  f3 : w.acquisition = false
  /-- [s11] 원문: "이 사건 교환계약이 체결된 뒤" -/
  f4 : w.kind = .exchange
  /-- [s8] 원문: "원고가 1990. 2. 8. 소외 여주중앙교회(이하 소외 교회라 한다)와의 사이에 원고 소유인 이 사건 토지들과 소외 교회 건물 및 그 부지를 교환하기로 하는 계약을 체결" -/
  f5 : w.contract = some 19900208
  /-- [s8] 원문: "각 교환대상물에 관한 소유권이전등기는 1991. 8. 2.자로 마쳐졌는데" -/
  f6 : w.reg = some 19910802
  /-- [s12] 원문: "그 양도시기를 그 소유권이전등기 접수일로 보고 양도소득세를 부과한 이 사건 과세처분" -/
  f7 : w.premise = some (.on 19910802)

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "교환계약의 당사자 사이에서는 그 때부터 원고가 교회건물 및 그 부지에 대한 실질적인 처분권을 취득하였음을 전제로 그 사용대가로 지급한 것으로 보아야 하고, 또 주무관청의 인가가 남으로 인해 소외 교회는 원고의 요구에 따라 언제든지 교회건물 및 그 부지에 관한 소유권이전등기절차를 마쳐줄 수 있게 되었다 할 것이므로, 적어도 그 무렵에는 이 사건 토지들의 양도대금이 청산되었다고 볼 것" -/
  a1 : ∃ d, d / 10000 = 1990 ∧ w.disposalPower d

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Unlawful w := by
  obtain ⟨d, hd, hp⟩ := ha.a1
  refine (Timing.exchange d hf.f4 hp).unlawful hf.f7 ?_
  intro h
  simp only [Premise.Fits] at h
  subst h
  exact absurd hd (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467
    kind := .exchange
    contract := some 19900208
    reg := some 19910802
    premise := some (.on 19910802)
    disposalPower := fun d => d = 19900821 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨⟨19900821, ?_, ?_⟩⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C95Nu7475
