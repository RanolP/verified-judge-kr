import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 2002-12-24 선고 2001두2133 (토지초과이득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-12-24_2001두2133.md` (sha256 `3f0c3b1e8ee14377…`).
문장 대장: `docs/pit98/ledger/2001두2133.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C2001Du2133

namespace I3

/-!
## 쟁점 2001두2133-3 — 보정용

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 맞다(시기 판단에서 처분이 적법하다)
[s18] 원문: "위와 같은 원심의 인정과 판단은 정당하고, 거기에 상고이유에서 주장하는 바와 같은 유휴토지의 취득시기에 관한 법리오해 등의 위법이 있다고 할 수 없다"

**미증명** (no_facts): 대금청산일의 날짜(1989. 4. 3.)는 원고 주장을 소개한 절(s17 '… 그 대금청산일인 1989. 4. 3.에 원고들이 이를 취득하였다는 전제하에 이루어진 피고의 이 사건 처분은 위법하다는 주장')에만 적혀 있다. 원심의 인정·판단 부분은 '매매계약 후 대금이 모두 지급된 이상 그 대금청산일에 … 취득하였다'고만 하여 날짜가 없고, 인정사실은 '판시와 같은 사실'로 생략되어 있다. 날짜가 없으면 본문(대금청산일) 규칙의 판 요건(1983. 1. 1. 이후)을 보일 수 없다. 처분이 전제한 취득일도 같은 주장 절에만 있다. 법원이 '그 대금청산일'로 받은 것으로 보아 s17의 날짜를 paid와 premise로 적으면 Lawful w가 나온다. 당사자 주장 절의 날짜를 받을지는 사람이 정할 일이다. 청산일이 1983. 1. 1. 이후이면 (각 호에 해당하지 않는 한) 그 날이 취득시기라는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제53조 제1항" -/
  f2 : w.decreeBefore = some 14467
  /-- [s17] 원문: "이 사건 토지에 관한 매매계약 후 대금이 모두 지급된 이상 그 대금청산일에" -/
  f3 : ∃ d, w.paid = some d
  /-- [s17] 원문: "이 사건 토지에 관한 매매계약 후 대금이 모두 지급된 이상" -/
  f4 : w.kind = .sale
  /-- [s17] 원문: "그 대금청산일에 원고들이 이를 취득하였다고 봄이 상당하다" -/
  f5 : w.acquisition = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∀ d, w.paid = some d → 19830101 ≤ d → ¬ PaymentExcepted w → Timing w .payment d := by
  intro d hd h hx
  exact Timing.pay hx (newAct_of_date (by simp [hf.f1]) (by simp [decreeAllows, hf.f2]) h) (.paid d hd)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 14467
    acquisition := true
    paid := some 19890403 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ⟨19890403, ?_⟩, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.TransferDate.Cases.C2001Du2133
