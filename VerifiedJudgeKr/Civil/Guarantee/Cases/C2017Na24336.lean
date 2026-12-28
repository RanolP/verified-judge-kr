import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 대구고등법원 2017-12-27 선고 2017나24336 (배당이의)

원문: precedent-kr `민사/하급심/대구고등법원_2017-12-27_2017나24336.md` (sha256 `dd8cd24a9bf93f3a…`).
문장 대장: `docs/guar428/ledger/2017나24336.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2017Na24336

namespace I1

/-!
## 쟁점 2017나24336-1 — hold-out(사후 검증)

법원의 결론: 주채무의 감소가 보증채무에 미치지 않는다
[s80] 원문: "개인회생절차에서 소외인의 면책결정이 확정되지 않은 이상, 원고 2의 피고에 대한 위 신용보증에 관한 구상금 연대보증채무가 감경 또는 면제되지 않는다고 할 것이므로"

**미증명** (vocab_gap): 개인회생 변제계획인가를 받았으나 아직 면책결정이 없다는 사실을 옮길 값이 없다. Cut.plan은 회사정리계획·회생계획만 말한다. 변제계획인가만으로는 주채무가 줄지 않는다는 점(채무자회생법 제615조 제1항 단서)도 규칙에 없다. 이 점이 바로 다툰 점이어서 w.cut = .absent를 인정사실로 두면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "피고(신용보증기금)의 채권에 관한 연대보증인인 원고 2" -/
  f1 : w.nationalFund = true
  /-- [s15] 원문: "피고는 2016. 3. 16. 대구은행에 233,752,496원을 대위변제하고" -/
  f2 : 233752496 ≤ w.burden

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    nationalFund := true
    burden := 233752496 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Guarantee.Cases.C2017Na24336
