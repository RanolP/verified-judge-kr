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
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (11개) -/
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
  /-- [s10] 원문: "한국감정원에 시가감정을 의뢰한 결과 동 대지의 같은해 6.23 현재의 시가가 금 100,000원으로 감정평가되었음" -/
  f6 : w.appraisals = [100000]
  /-- [s11] 원문: "이 사건 토지" -/
  f7 : w.asset = .realEstate
  /-- [s10] 원문: "동 대지의 같은해 6.23 현재의 시가" -/
  f8 : w.appraisedAsOf = some 19820623
  /-- [s10] 원문: "이건 토지중 대지화 된 부분의 싯가가 평당 금100,000원 상당이었음" -/
  f9 : w.appraisedChanged = some true
  /-- [s8] 원문: "같은해 7.3 이건 토지에 대하여 위 약정대로 평당 금 1,350원에 매매계약이 체결된 사실" -/
  f10 : w.contractDate = some 19820703
  /-- [s10] 원문: "그 제한이 모두 해제되고 그중 일부는 이미 대지로 조성된 뒤에 이건 매매계약이 체결된 것" -/
  f11 : w.changedBeforeContract = some true

theorem holding (w : World) (hf : Findings w) : Denied w ∧ AppraisalFitsDeal w := by
  refine ⟨⟨by simp [IncomeCovered, hf.f1, hf.f5], Or.inr (Or.inr (Or.inl (Or.inl hf.f2))), ?_⟩, ⟨19820623, 19820703, hf.f8, hf.f10, by decide⟩, true, hf.f11, hf.f9⟩
  simp only [TypeMet, hf.f1, hf.f3]
  exact ⟨100000, .appraisal 100000 (by simp [hf.f6]) (by simp [hf.f7]), by simp [hf.f4], Or.inl (Or.inl hf.f1)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art55
    taxpayerRepresents := true
    deal := .sale
    price := 1350
    income := .transfer
    asset := .realEstate
    appraisals := [100000]
    appraisedAsOf := some 19820623
    appraisedChanged := some true
    contractDate := some 19820703
    changedBeforeContract := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C86Nu13
