import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 1986-08-19 선고 86누13 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-08-19_86누13.md` (sha256 `05d8c1fee3b0bee7…`).
문장 대장: `docs/pit101/ledger/86누13.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C86Nu13

namespace I1

/-!
## 쟁점 86누13-1 — hold-out(사후 검증)

법원의 결론: 부당행위계산 부인 처분이 적법하다
[s12] 원문: "조세의 부담을 부당하게 감소시킨 거래행위에 해당된다"

**미증명** (rule_gap): 다툼은 시가를 어느 시점·현황(약정 당시 임야, 계약 체결 당시 대지)으로 보는지다. 감정가액을 시가로 보는 규칙에 평가 기준시점이 없어 그 판단 없이 성립한다. 거래 당시를 기준으로 한다는 다른 판결의 법리(88누5273, 99두1731, 2010두1484)는 대금을 확정지은 때를 말하는데, 대금(평당 1,350원)은 1981. 5. 6.의 약정에서 이미 정해졌다. 그 약정이 아니라 1982. 7. 3.의 매매계약을 거래로 본 것은 이 사건에 대한 판단(s10)뿐이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1982.12.21 법률 제3576호로 개정되기 전의 것) 제55조 제1항" -/
  f1 : w.basis = .art55
  /-- [s8] 원문: "동인이 대표자로서 설립 운영하고 있는 의료법인" -/
  f2 : w.taxpayerRepresents = true
  /-- [s11] 원문: "평당 1,350원으로 결가하여 동 유지재단에 양도한" -/
  f3 : w.deal = .sale
  /-- [s11] 원문: "평당 1,350원" -/
  f4 : w.price = 1350
  /-- [s10] 원문: "양도차익산정" -/
  f5 : w.income = .transfer
  /-- [s11] 원문: "이 사건 토지" -/
  f7 : w.asset = .realEstate

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : IncomeCovered w ∧ Related w := by
  exact ⟨by simp [IncomeCovered, hf.f1, hf.f5], Or.inr (Or.inr (Or.inl (Or.inl hf.f2)))⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art55
    taxpayerRepresents := true
    deal := .sale
    price := 1350
    income := .transfer
    asset := .realEstate }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C86Nu13
