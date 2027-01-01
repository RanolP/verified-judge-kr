import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2005-06-10 선고 2004두14168 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-06-10_2004두14168.md` (sha256 `30cb1088e892d617…`).
문장 대장: `docs/cit19/ledger/2004두14168.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2004Du14168

namespace I1

/-!
## 쟁점 2004두14168-1 — 보정용

법원의 결론: 손금에 산입하지 않는다
[s12] 원문: "이러한 법리와 관련 증거들을 기록에 비추어 살펴보면, 원심의 위와 같은 인정과 판단은 정당하고, 거기에 상고이유의 주장과 같은 채증법칙 위반으로 인한 사실오인, 심리미진, 입증책임에 관한 법리오해 등의 위법이 있다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: false_cost_burden
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "주식회사 대진유업상사가 실물거래 없이 단순히 가공의 세금계산서만을 발행하는 이른바 자료상으로 판명되자" -/
  f1 : w.reportedFalse = true
  /-- [s9] 원문: "원고가 위 기간 동안 불특정 다수의 주유소로부터 경유를 구입하고도 세금계산서만 주식회사 대진유업상사로부터 교부받았다는 원고의 주장사실" -/
  f2 : w.claimsExtraCost = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "주장사실을 인정할 증거가 없다는 이유로" -/
  a1 : w.noEvidence = true

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NotDeductible w := by
  exact .shamCost hf.f1 hf.f2 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedFalse := true
    claimsExtraCost := true
    noEvidence := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Deduction.Cases.C2004Du14168
