import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Rules

/-!
# 대법원 1995-05-23 선고 94누13831 (종합토지세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-05-23_94누13831.md` (sha256 `e3a7628896998575…`).
문장 대장: `docs/prop107/ledger/94누13831.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyTaxpayer.Cases.C94Nu13831

namespace I2

/-!
## 쟁점 94누13831-2 — hold-out(사후 검증)

법원의 결론: 지목된 사람이 납세의무자다(파기환송은 그 방향)
[s19] 원문: "원고가 이 사건 토지를 취득한 날은 이 사건 매매계약상의 잔금지급일인 1991. 9. 25.이라고 할 것이다"

**미증명** (no_facts): 과세기준일(부과연도)이 판결문에 없다. 취득일 1991. 9. 25.까지만 정할 수 있고 어느 해의 납세의무인지 알 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "계약체결시 정하여진 일자에" -/
  f1 : w.holding = some .paidBuyer
  /-- [s19] 원문: "잔금지급일인 1991. 9. 25." -/
  f2 : w.balancePaidDate = some 19910925

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : 19910925 ≤ w.taxDate → ActualOwner w := by
  intro h
  exact ActualOwner.paidBuyer hf.f1 19910925 hf.f2 h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    holding := some .paidBuyer
    balancePaidDate := some 19910925 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.PropertyTaxpayer.Cases.C94Nu13831
