import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2015-01-15 선고 2012두4111 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-01-15_2012두4111.md` (sha256 `9f60dee622342694…`).
문장 대장: `docs/cit41/ledger/2012두4111.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C2012Du4111

namespace I1

/-!
## 쟁점 2012두4111-1 — 검증용(사후 검증)

법원의 결론: 과세처분이 위법하다
[s20] 원문: "이러한 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: reserve_choice
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "흡수합병하게 된" -/
  f1 : w.method = .mergedAsset
  /-- [s18] 원문: "2003. 9. 30." -/
  f2 : w.acqDate = some 20030930
  /-- [s18] 원문: "2003. 9. 30." -/
  f3 : w.era = some (eraOfDate 20030930)
  /-- [s18] 원문: "여신전문금융회사인 국민카드가 합병 당시 보유한 채권" -/
  f4 : w.financialClaims = true
  /-- [s18] 원문: "국민카드는 위 의제사업연도에 대손충당금을 설정하지 아니하였고" -/
  f5 : w.reserveLeftOut = true
  /-- [s18] 원문: "여신전문금융회사인 국민카드" -/
  f6 : w.creditFinance = true
  /-- [s18] 원문: "합병 후 2003 사업연도 결산을 하면서 이 사건 대손충당금을 ‘합병관련대손충당금전입액 등’으로 계상한 사실" -/
  f7 : w.acquirerReserved = true
  /-- [s18] 원문: "실질과세의 원칙상 그 소득신고에 오류·탈루가 있는 경우이거나 부당행위계산부인의 대상에 해당한다고 보아" -/
  f8 : w.deniedAsAvoidance = true

theorem holding (w : World) (hf : Findings w) : ReserveDenialBarred w := by
  exact ⟨hf.f1, hf.f6, by simp [basis, eraOfDate, hf.f1, hf.f2, hf.f3, hf.f4], hf.f5, hf.f7, hf.f8⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := .mergedAsset
    acqDate := some 20030930
    era := some (eraOfDate 20030930)
    financialClaims := true
    reserveLeftOut := true
    creditFinance := true
    acquirerReserved := true
    deniedAsAvoidance := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.AssetCost.Cases.C2012Du4111
