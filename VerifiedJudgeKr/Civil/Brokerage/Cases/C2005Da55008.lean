import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2007-02-08 선고 2005다55008 (손해배상)

원문: precedent-kr `민사/대법원/대법원_2007-02-08_2005다55008.md` (sha256 `b77938da739f21c6…`).
문장 대장: `docs/broker33/ledger/2005다55008.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2005Da55008

namespace I1

/-!
## 쟁점 2005다55008-1 — 보정용

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임) 또는 중개보조원 자신의 불법행위책임이 있다
[s9] 원문: "이 사건 임대차계약 체결 이후 과정에 있어서의 소외 1의 행위는 법 제19조 제1항의 중개업자가 중개행위를 함에 있어서 고의 또는 과실로 인하여 거래당사자에게 재산상의 손해를 발생하게 한 때에 해당한다"

**미증명** (vocab_gap): 순환: 계약 체결로 중개행위가 끝났는지가 쟁점인데, 규칙은 followThroughPlanned(이행 주선의 예정) 판단을 받아야만 체결 뒤의 행위를 중개행위로 본다. 그 판단의 근거가 된 약정(등기 경료, 잔금 때까지 등기부상 하자 금지)을 옮길 어휘가 없다. 고의·과실과 손해도 원심이 부정해 다투어진 점이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고는 법 제35조의2의 규정에 의하여 법 제19조 제1항 소정의 중개업자의 손해배상책임을 보장하기 위한 공제사업을 행하는 사업자" -/
  f1 : w.defendant = some .association
  /-- [s8] 원문: "중개업자인 소외 1의 알선으로" -/
  f2 : w.actor = some .broker
  /-- [s8] 원문: "중개업자인 소외 1의 알선으로 소외 2와 사이에" -/
  f3 : w.dealRole = some .intermediary
  /-- [s8] 원문: "(이하 ‘이 사건 주택’이라 한다)를 보증금 6,500만 원에 임차하기로 하는 내용의 임대차계약" -/
  f4 : w.object = some .building
  /-- [s9] 원문: "이 사건 임대차계약 체결 이후 과정에 있어서의 소외 1의 행위" -/
  f5 : w.stage = some .performance
  /-- [s8] 원문: "를 보증금 6,500만 원에 임차하기로 하는 내용의 임대차계약(이하 ‘이 사건 임대차계약’이라 한다)을 체결하면서 당일 소외 2에게 계약금 650만 원을 지급한 사실" -/
  f6 : w.victim = some .party

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.defendant = some .association ∧ Attributed w ∧ ObjectOk w ∧ w.dealRole = some .intermediary ∧ w.stage = some .performance ∧ w.victim = some .party := by
  exact ⟨hf.f1, Or.inl hf.f2, objectOk_of w hf.f4 (by simp [Obj.Covered]), hf.f3, hf.f5, hf.f6⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .association
    actor := some .broker
    dealRole := some .intermediary
    object := some .building
    stage := some .performance
    victim := some .party }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2005Da55008
