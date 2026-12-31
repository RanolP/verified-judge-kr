import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1980-10-27 선고 79다2267 (주주총회결의부존재확인)

원문: precedent-kr `민사/대법원/대법원_1980-10-27_79다2267.md` (sha256 `49482d192f3a7398…`).
문장 대장: `docs/shmeet376/ledger/79다2267.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C79Da2267

namespace I1

/-!
## 쟁점 79다2267-1 — hold-out(사후 검증)

법원의 결론: 결의를 다투는 소가 부적법하거나 기간이 지났다
[s16] 원문: "채권자인 원고들의 권리나 법적지위가 현실적으로 직접 어떠한 구체적인 영향을 받았다고도 할 수 없으니, 이 점에 관한 원고들의 청구는 배척되고 말것이 뚜렷하므로"

이 판결이 스스로 세운 법리로 증명함: creditor_interest
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "채권자인 원고들의" -/
  f1 : w.plaintiff = some .creditor
  /-- [s16] 원문: "채권자인 원고들의 권리나 법적지위가 현실적으로 직접 어떠한 구체적인 영향을 받았다고도 할 수 없으니, 이 점에 관한 원고들의 청구는 배척되고" -/
  f2 : w.claimsAs = some [.creditor]
  /-- [s16] 원문: "원고들은 주주총회의 결의에 의하여 구체적으로 어떤 권리나 법적지위를 침해 당하였거나 또는 직접적으로 무슨 영향을 받게 되었는지를 주장하지 아니하였을 뿐 아니라" -/
  f3 : w.effectPleaded = some false

theorem holding (w : World) (hf : Findings w) : ClaimFails w := by
  exact ⟨_, hf.f2, by simp, by simp [CapacityFails, hf.f3]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    plaintiff := some .creditor
    claimsAs := some [.creditor]
    effectPleaded := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C79Da2267
