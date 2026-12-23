import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2010-01-14 선고 2007두5646 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-01-14_2007두5646.md` (sha256 `96f76987bd93cbf5…`).
문장 대장: `docs/inh60/ledger/2007두5646.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2007Du5646

namespace I2

/-!
## 쟁점 2007두5646-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s22] 원문: "이러한 원심의 판단에는 외국에 있는 비상장법인 주식의 평가에 관한 법리를 오해하여 필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 위법이 있고"

**미증명** (court_undetermined): 대법원은 외국 비상장법인 주식에 구 시행령 제54조의 보충적 평가방법을 그대로 적용하는 것이 부적당하지 않은지를 원심이 심리하지 않았다는 이유로 파기환송했다. 과세관청의 평가가 적법한지에 관한 결론은 내지 않았다. 외국 재산 평가의 특칙(구 시행령 제58조의3)과 '적용이 부적당하지 않을 것'이라는 요건은 규칙에도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2000. 12. 29. 법률 제6301호로 개정되기 전의 것) 제60조" -/
  f1 : w.act = some .ietga
  /-- [s21] 원문: "이 사건 산식에 의하여 그 증여의제가액을 산정함에 있어서" -/
  f2 : w.cause = .gift
  /-- [s21] 원문: "미국 다림이 미국에 있는 비상장법인임에도 그 주식의" -/
  f3 : w.asset = .unlistedShare
  /-- [s21] 원문: "위 보충적 평가방법을 그대로 적용하여 산정한 1주당 순손익가치(외국환거래법에 의한 기준환율로 환산한 금액)를 미국 다림의 ‘증자전 1주당 평가가액’으로 본 피고의 처분" -/
  f4 : w.method = .supplementary

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    asset := .unlistedShare
    method := .supplementary }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C2007Du5646
