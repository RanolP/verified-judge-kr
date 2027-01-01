import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 1981-05-26 선고 80다2109 (전부금)

원문: precedent-kr `민사/대법원/대법원_1981-05-26_80다2109.md` (sha256 `42d5cff3e0698dd8…`).
문장 대장: `docs/mort360/ledger/80다2109.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C80Da2109

namespace I1

/-!
## 쟁점 80다2109-1 — hold-out(사후 검증)

법원의 결론: 물상대위의 대상이 아니다
[s13] 원문: "보상금(실질은 매매대금)에 대하여 물상대위권을 행사할 수 없다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: fund_purchase
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "토지취득에 관하여 성립된 협의는 토지수용법상의 협의가 아니라 공공용지의 취득 및 손실보상에 관한 특례법에 따른 협의로 인정하였는 바" -/
  f1 : w.fund = some .agreedPurchase

theorem holding (w : World) (hf : Findings w) : ¬ FundCovered w := by
  rintro ⟨f, h, hc⟩
  rw [hf.f1] at h
  cases h
  exact hc

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    fund := some .agreedPurchase }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C80Da2109
