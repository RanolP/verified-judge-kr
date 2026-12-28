import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2021-12-16 선고 2021다255648 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2021-12-16_2021다255648.md` (sha256 `b429e316d512baa3…`).
문장 대장: `docs/mort360/ledger/2021다255648.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2021Da255648

namespace I1

/-!
## 쟁점 2021다255648-1 — 검증용(사후 검증)

법원의 결론: 그 채권은 (판결이 든 확정 시점을 기준으로) 근저당권으로 담보된다
[s37] 원문: "이 사건 근저당권의 피담보채무는 온렌딩시설자금과 중소기업자금 대출채무라고 봄이 타당하다"

**미증명** (no_facts): 변경계약이 피담보채권 확정 전에 있었다는 인정사실 구절이 없다. 판결문은 "당시 온렌딩시설자금 대출채무가 확정되었다고 볼 자료가 없다"(s35)고만 하므로 이를 확정 전 변경이라는 사실로 옮기면 구절보다 더 말하게 된다. 변경 합의(s12)만 옮기고, 확정 전이면 범위가 바뀐다는 조건부 명제만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "2015. 11. 12. 이 사건 근저당권의 피담보채무 범위를 변경하기로 합의하는 근저당권설정 변경계약을 체결하였다" -/
  f1 : w.changeAgreed = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.changeBeforeFix = some true → ScopeChanged w := by
  exact fun h => ⟨hf.f1, h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    changeAgreed := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2021다255648-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s38] 원문: "피고가 채권액을 초과하여 이 사건 토지 매각대금을 배당받았는지 심리했어야 한다"

**미증명** (court_undetermined): 추가된 중소기업자금 대출내역을 심리해 피고가 채권액을 초과해 배당받았는지 심리했어야 한다며 파기환송하였다(s38). 배당표의 채권금액은 인정된 채권액이 아니므로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "채권최고액 4,332,000,000원인 1순위 근저당권설정등기가 되었고" -/
  f1 : w.kind = some .keun
  /-- [s9] 원문: "채권최고액 4,332,000,000원" -/
  f2 : w.maxAmount = some 4332000000

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .keun,
    maxAmount := some 4332000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Mortgage.Cases.C2021Da255648
