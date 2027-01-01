import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1988-05-24 선고 87누990 (자동차운송사업면허취소처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1988-05-24_87누990.md` (sha256 `836d173f49042b10…`).
문장 대장: `docs/admappeal27/ledger/87누990.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C87Nu990

namespace I1

/-!
## 쟁점 87누990-1 — 보정용

법원의 결론: 심판청구가 청구기간 안에 있었다(또는 기간이 지나지 않았다)
[s10] 원문: "원고가 행정심판청구기간을 지켰음이 역수상 뚜렷하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 행정심판을 청구한 것은 1987.2.10임이 명백하다" -/
  f1 : w.filed = some 19870210
  /-- [s7] 원문: "1986.12.12 원고에게 이를 통지하였다는 것" -/
  f2 : w.known = some (.received 19861212 .self)
  /-- [s7] 원문: "피고가 원고에 대하여 자동차운송사업면허취소처분을 하고" -/
  f3 : w.thirdParty = some false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.special = none
  /-- [s7] 원문: "1986.12.12 원고에게 이를 통지하였다는 것" -/
  f5 : w.acted = some 19861212
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.actedMonths = none

theorem holding (w : World) (hf : Findings w) : Timely w := by
  refine ⟨19870210, Or.inl hf.f1, Or.inr <| Or.inr ⟨Or.inr (Or.inr (Or.inr <| Or.inr ⟨Or.inl hf.f3, Or.inr
    ⟨19861212, 60, ?_, baseDays_60 w hf.f4 (by decide) (by decide), within_of w (by decide)⟩⟩)),
    Or.inl ⟨19861212, hf.f5, Or.inl ⟨hf.f6, within_of w (by decide)⟩⟩⟩⟩
  simp [NotBefore, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 19870210
    known := some (.received 19861212 .self)
    thirdParty := some false
    special := none
    acted := some 19861212 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C87Nu990
