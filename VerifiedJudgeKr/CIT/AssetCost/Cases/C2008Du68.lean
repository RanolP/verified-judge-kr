import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2010-10-14 선고 2008두68 (특별부가세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-10-14_2008두68.md` (sha256 `78671dafc47256dc…`).
문장 대장: `docs/cit41/ledger/2008두68.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C2008Du68

namespace I2

/-!
## 쟁점 2008두68-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s16] 원문: "심리·판단하지 아니한 채"

**미증명** (court_undetermined): 그 건설자금이자가 이 사건 토지의 매입에 쓴 차입금의 이자인지 원심이 심리하지 않았다고 하여 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "재고자산으로 계상하였다가" -/
  f1 : w.inventory = true
  /-- [s12] 원문: "차입금 이자 상당액으로" -/
  f2 : w.constructionInterest = true
  /-- [s12] 원문: "2000. 3. 7. 한국토지공사에" -/
  f3 : w.transferDate = some 20000307

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.inventory = true ∧ (w.interestForThisAsset → SurtaxInterestIncluded w) := by
  exact ⟨hf.f1, fun h => ⟨hf.f2, h⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    inventory := true
    constructionInterest := true
    transferDate := some 20000307 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.AssetCost.Cases.C2008Du68
