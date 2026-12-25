import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2006-01-26 선고 2005두6300 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-01-26_2005두6300.md` (sha256 `29972a5c018c326d…`).
문장 대장: `docs/nts15/ledger/2005두6300.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2005Du6300

namespace I1

/-!
## 쟁점 2005두6300-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s13] 원문: "신의성실의 원칙에 위반된다는 피고의 주장을 배척한 조치는 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: later_contest
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 자산을 과대계상하거나 부채를 과소계상하는 등의 방법으로 분식결산한 기업회계서류를 기초로 하여 법인세 과세표준과 세액을 결정한" -/
  f1 : w.betrayalGrounds = [.laterContest]

theorem holding (w : World) (hf : Findings w) : ¬ TaxpayerBreach w := by
  exact no_taxpayer_of_laterContest w (by simp [hf.f1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    betrayalGrounds := [.laterContest] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C2005Du6300
