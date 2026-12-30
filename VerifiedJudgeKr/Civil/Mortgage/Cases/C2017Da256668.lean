import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2022-08-11 선고 2017다256668 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2022-08-11_2017다256668.md` (sha256 `86a878d97aec3ca9…`).
문장 대장: `docs/mort360/ledger/2017다256668.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2017Da256668

namespace I1

/-!
## 쟁점 2017다256668-1 — 검증용(사후 검증)

법원의 결론: 물상대위로 우선변제를 받는다
[s32] 원문: "원고는 배당기일까지의 부대채권을 포함하여 이 사건 제1, 2순위 근저당권자로서 원래 우선변제권을 행사할 수 있는 범위 내에서"

**미증명** (rule_gap): 쟁점은 압류신청서에 부대채권을 신청일 무렵까지의 금액으로 적었어도 배당기일까지의 부대채권을 우선배당받는지이다. 규칙은 물상대위의 대상·방법·시한만 정하고 우선변제받는 부대채권의 범위나 신청서 기재의 효과를 다루지 않는다. 제3채무자 송달일도 적혀 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "소외인의 소외 조합에 대한 청산금 및 수용보상금채권" -/
  f1 : w.fund = some .expropriation
  /-- [s21] 원문: "이 사건 제2순위 근저당권에 기한 물상대위권을 행사하여" -/
  f2 : w.exercise = some .attachment
  /-- [s21] 원문: "2014. 12. 4. 그 압류 및 추심명령을 받았다" -/
  f3 : w.orderedOn = some 20141204
  /-- [s24] 원문: "2015. 11. 4. 압류경합 상태에서 이 사건 채권액 전부를 공탁하고 그 사유신고를 하였으며" -/
  f4 : w.demandDeadline = some 20151104

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : FundCovered w ∧ Exercised w := by
  exact ⟨⟨_, hf.f1, trivial⟩, Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    fund := some .expropriation,
    exercise := some .attachment,
    orderedOn := some 20141204,
    demandDeadline := some 20151104 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C2017Da256668
