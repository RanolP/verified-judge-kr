import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 2011-05-13 선고 2008두1849 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-05-13_2008두1849.md` (sha256 `90154e9c8c9eb575…`).
원심: 서울고등법원 2007-12-26 선고 2007누20210, precedent-kr `세무/하급심/서울고등법원_2007-12-26_2007누20210.md` (sha256 `5cab425451c543b7…`).
문장 대장: `docs/pit101/ledger/2008두1849.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C2008Du1849

namespace I1

/-!
## 쟁점 2008두1849-1 — 보정용

법원의 결론: 부당행위계산 부인 처분이 적법하다
[s15] 원문: "원심의 이러한 판단은 정당한 것으로 수긍할 수 있고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "제101조" -/
  f1 : w.basis = .art101
  /-- [s13] 원문: "이 사건 비상장주식" -/
  f2 : w.asset = .unlistedShare
  /-- [s22] 원문: "원고 1에게 이 사건 비상장주식을" -/
  f3 : w.deal = .sale
  /-- [s22] 원문: "그의 형인 원고 1에게" -/
  f4 : w.kin = some .sibling
  /-- [s22] 원문: "양도소득세" -/
  f5 : w.income = .transfer
  /-- [원심 서울고등법원 2007-12-26 선고 2007누20210 · a19] 원문: "1주당 가액 18,830원으로 하여"
  상급심이 수긍함: [s15] "원심의 이러한 판단은 정당한 것으로 수긍할 수 있고" -/
  f6 : w.price = 18830
  /-- [원심 서울고등법원 2007-12-26 선고 2007누20210 · a150] 원문: "보충적 평가방법으로 평가한 1비상장주식의 1주당 시가가 24,456원"
  상급심이 수긍함: [s23] "원심의 이러한 판단은 수긍할 수 있고" -/
  f7 : w.supplementaryValue = some 24456

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "이 사건 비상장주식에 대한 시가를 산정하기 어렵다고 보아" -/
  a1 : w.marketHardToFind

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : DeniedType w := by
  have hm : Market w 24456 := Market.supplementary 24456 hf.f2 hf.f7 ha.a1
  refine ⟨by simp [IncomeCovered, hf.f1, hf.f5], Or.inl ⟨.sibling, hf.f4, trivial⟩, ?_⟩
  unfold TypeMet
  rw [hf.f1, hf.f3]
  exact ⟨24456, hm, by rw [hf.f6]; decide, Or.inr (Or.inr (by rw [hf.f6]; decide))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art101
    asset := .unlistedShare
    deal := .sale
    kin := some .sibling
    income := .transfer
    price := 18830
    supplementaryValue := some 24456
    marketHardToFind := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C2008Du1849
