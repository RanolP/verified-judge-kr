import VerifiedJudgeKr.CIT.Donation.Rules

/-!
# 대법원 1987-07-21 선고 87누245 (법인세 부과 처분 취소)

원문: precedent-kr `세무/대법원/대법원_1987-07-21_87누245.md` (sha256 `c363a7df021b8d09…`).
문장 대장: `docs/cit25/ledger/87누245.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Donation.Cases.C87Nu245

namespace I1

/-!
## 쟁점 87누245-1 — hold-out(사후 검증)

법원의 결론: 처분이 그르다(쟁점 부분)
[s16] 원문: "조처는 정당하고"

이 판결이 스스로 세운 법리로 증명함: service_total_cost
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "광고물제작 및 그에 따른 광고업무일체를 대행토록 하고 대행수수료로서 광고료의 8%를 지급" -/
  f1 : w.paidForServices = true
  /-- [s10] 원문: "대행수수료로서 광고료의 8%를 지급해 왔으며" -/
  f2 : w.serviceCost = some 108
  /-- [s9] 원문: "지정대행업체를 통하여 광고방송을 의뢰하였더라면 광고료 이외에 따로 광고대행수수료를 지출해야 하는 부담을 면할 수 있었을 것임" -/
  f3 : w.serviceCostNormal = some 100

theorem holding (w : World) (hf : Findings w) : NotDonation w := by
  exact .services 108 100 hf.f1 hf.f2 hf.f3 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paidForServices := true
    serviceCost := some 108
    serviceCostNormal := some 100 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Donation.Cases.C87Nu245
