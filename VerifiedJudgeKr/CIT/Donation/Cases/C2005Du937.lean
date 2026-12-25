import VerifiedJudgeKr.CIT.Donation.Rules

/-!
# 대법원 2006-01-12 선고 2005두937 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-01-12_2005두937.md` (sha256 `6eb06193df6ee16e…`).
문장 대장: `docs/cit25/ledger/2005두937.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Donation.Cases.C2005Du937

namespace I1

/-!
## 쟁점 2005두937-1 — 보정용

법원의 결론: 처분이 그르다(쟁점 부분)
[s9] 원문: "원심의 위와 같은 사실인정과 판단은 정당하고"

**미증명** (other): 전제 comparableNormal의 근거 문장은 '취득가액 18,000원이 객관적 교환가치를 반영한 적정가격'이라는 시가 결론이다. 시가가 다툼이므로 결론을 받은 셈이다. 매매실례의 정상성을 거래 사정에서 정하는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고들이 1998. 12. 31. 이 사건 주식을 취득한 가격인 1주당 18,000원" -/
  f1 : w.purchasePrice = some 18000
  /-- [s9] 원문: "매매(1999. 7. 9.)에서 FMK 주식이 1주당 18,000원의 가격으로 매매된 점" -/
  f2 : w.comparablePrice = some 18000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "일반적이고 정상적인 거래에 의하여 형성된 객관적 교환가치를 반영한 적정가격" -/
  a1 : w.comparableNormal

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.purchasePrice = some 18000 ∧ w.comparablePrice = some 18000 := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    purchasePrice := some 18000
    comparablePrice := some 18000
    comparableNormal := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Donation.Cases.C2005Du937
