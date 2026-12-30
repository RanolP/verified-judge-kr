import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 2011-11-24 선고 2011두18786 (과징금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2011-11-24_2011두18786.md` (sha256 `4070d4c09d2503d5…`).
문장 대장: `docs/admappeal27/ledger/2011두18786.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C2011Du18786

namespace I1

/-!
## 쟁점 2011두18786-1 — hold-out(사후 검증)

법원의 결론: 심판청구가 청구기간을 지나 부적법하다
[s13] 원문: "위 행정심판은 원고가 이 사건 처분이 있음을 안 날부터 90일을 넘겨 청구한 것으로서 부적법하고"

**미증명** (vocab_gap): 처분서를 받은 사람이 "원고의 동료"인데 Receiver에는 본인, 사무원·피용자·동거인, 경비원만 있다. 동료를 staff로 옮기면 구절보다 더 말하게 되고, 2009. 9. 7.에 원고가 알았다는 별도의 사실 인정도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "2009. 12. 28. 국무총리행정심판위원회에 행정심판을 청구하였으나" -/
  f1 : w.filed = some 20091228
  /-- [s13] 원문: "2009. 9. 7. 원고의 동료 소외인이 이를 수령한" -/
  f2 : w.receivedOn = some 20090907
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.special = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Started w 20090907 → ∃ f, w.filed = some f ∧ PastKnown w f := by
  intro h
  exact ⟨20091228, hf.f1, 20090907, 90, h, baseDays_90 w hf.f3 (by decide) (by decide), not_within_of w (by decide)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 20091228
    receivedOn := some 20090907 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C2011Du18786
