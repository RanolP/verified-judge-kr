import VerifiedJudgeKr.CIT.Donation.Rules

/-!
# 대법원 1983-04-26 선고 80누527 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-04-26_80누527.md` (sha256 `5e21584572aa7b9d…`).
문장 대장: `docs/cit25/ledger/80누527.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Donation.Cases.C80Nu527

namespace I2

/-!
## 쟁점 80누527-2 — hold-out(사후 검증)

법원의 결론: 처분이 그르다(쟁점 부분)
[s24] 원문: "위 조치는 모두 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "위 규정의 최고한도액인 50억원" -/
  f1 : w.ceilingOnQuotient = true
  /-- [s24] 원문: "50억원의 2분의 1인 25억원을 접대비용인 한도액으로 계산하여" -/
  f2 : w.capitalCeilingUsed = some 2500000000

theorem holding (w : World) (hf : Findings w) : CapitalCeilingWrong w := by
  exact .lowered 2500000000 hf.f1 hf.f2 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ceilingOnQuotient := true
    capitalCeilingUsed := some 2500000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 80누527-3 — hold-out(사후 검증)

법원의 결론: 처분이 그르다(쟁점 부분)
[s26] 원문: "위 조치 역시 수긍이 가고"

**미증명** (rule_gap): 다툼은 외국영업소의 접대비 성격 지출이 '해외시장 개척비'인가이다. 당시 시행령 제12조②11호는 해외에서 쓰는 접대비를 해외시장개척비에 넣지만 접대비 한도에서 뺀다는 문언은 법 제18조의2와 시행령에서 찾지 못했고, '해외시장 개척비에 해당'을 받으면 결론을 되풀이한다.
-/

end I3

end VJK.CIT.Donation.Cases.C80Nu527
