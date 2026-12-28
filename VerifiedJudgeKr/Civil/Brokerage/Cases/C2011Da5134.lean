import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2011-12-27 선고 2011다5134 (공제금)

원문: precedent-kr `민사/대법원/대법원_2011-12-27_2011다5134.md` (sha256 `37e36a10a0e9a0f4…`).
문장 대장: `docs/broker33/ledger/2011다5134.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2011Da5134

namespace I1

/-!
## 쟁점 2011다5134-1 — 보정용

법원의 결론: 중개행위에 해당한다(책임의 다른 요건은 따로 본다)
[s13] 원문: "중개업자 소외 1이 중개한 대상물은 이 사건 빌라 제2층 1호라고 보아야 하고"

**미증명** (vocab_gap): 순환: 거래의 목적물이 빌라인지 특별분양권인지가 유일한 쟁점이다. 법원은 계약서의 표시, 등기, 채무 인수, 대금 결정 경위를 종합해 해석했고 그 해석을 끌어낼 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "소외 1이 그 매매를 알선하면서" -/
  f2 : w.dealRole = some .intermediary
  /-- [s13] 원문: "소외 1이 그 매매를 알선하면서" -/
  f3 : w.stage = some .forming

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    dealRole := some .intermediary
    stage := some .forming }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2011Da5134
