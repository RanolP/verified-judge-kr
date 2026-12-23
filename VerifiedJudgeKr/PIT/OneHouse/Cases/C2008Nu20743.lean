import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 서울고등법원 2009-06-09 선고 2008누20743 (양도소득세감액경정청구거부처분취소)

원문: precedent-kr `세무/하급심/서울고등법원_2009-06-09_2008누20743.md` (sha256 `b3d1d485426287a4…`).
문장 대장: `docs/pit_onehouse/ledger/2008누20743.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2008Nu20743

namespace I2

/-!
## 쟁점 2008누20743-2 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s32] 원문: "따라서 원고의 (1) 주장은 이유 없다"

**미증명** (no_facts): 이 판결문(항소심)은 처분의 경위를 제1심 판결 기재로 인용할 뿐이어서(s11) 양도일, 제1주택·제2주택의 취득일, 양도일 현재 세대가 가진 다른 주택에 관한 인정사실 문장이 없다. 제2주택 취득일(2003. 6. 4.)은 원고 주장 문장(s16)에만 나오고, 적용 시행령 표기(대통령령 제21301호로 개정되기 전의 것)도 원고 주장 문장(s16)에 있어 출처로 쓸 수 없다. 대장에 제1심 판결문이 들어 있지 않다. 법원이 인정한 것은 처분금지가처분 결정(2004. 2. 25., s24)과 '2주택자가 된 때로부터 1년이 경과한 뒤 양도'(s34)뿐인데, 전자는 어휘에 없고 후자는 날짜가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.transfer = none
  /-- [s34] 원문: "이 사건 제1주택을 양도한 자이어서" -/
  f2 : w.subject = .house

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2008누20743-3 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s36] 원문: "원고의 (2) 주장도 이유 없다"

**미증명** (no_facts): 이 판결문(항소심)은 처분의 경위를 제1심 판결 기재로 인용할 뿐이어서(s11) 양도일, 혼인일, 원고와 배우자가 가진 주택의 취득일·수에 관한 인정사실 문장이 없다. 2주택 보유자가 1주택 보유자와 혼인했다는 것은 원고 주장 문장(s17)과 법원의 일반적 설시(s34·s35 '그 이상의 주택을 가진 원고와 같은 경우')에만 나오고, 적용 시행령 표기도 원고 주장 문장(s16)에 있다. 대장에 제1심 판결문이 들어 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.transfer = none
  /-- [s34] 원문: "이 사건 제1주택을 양도한 자이어서" -/
  f2 : w.subject = .house

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.OneHouse.Cases.C2008Nu20743
