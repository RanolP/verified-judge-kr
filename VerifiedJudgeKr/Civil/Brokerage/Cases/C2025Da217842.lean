import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2026-08-13 선고 2025다217842 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2026-08-13_2025다217842.md` (sha256 `98a72edb527f39cb…`).
문장 대장: `docs/broker33/ledger/2025다217842.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2025Da217842

namespace I1

/-!
## 쟁점 2025다217842-1 — 검증용(사후 검증)

법원의 결론: 협회의 지급 거절 사유(무효·취소·시효)가 받아들여지지 않는다
[s24] 원문: "부동산의 관리대행 업무와 중개행위가 함께 이루어져 공제가입자의 공인중개사법 제30조 제1항에 따른 손해배상책임이 성립하는 경우에는 이 사건 약관 조항의 적용이 없다"

**미증명** (rule_gap): 규칙의 공제 거절 사유는 무효·취소·시효뿐이고, 공제약관의 면책조항(부동산 관리대행 업무로 인한 손해)과 그 해석·효력에 관한 법리를 담고 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고가 하는 공제사업에 의한 공제" -/
  f1 : w.defendant = some .association
  /-- [s9] 원문: "개업공인중개사인 제1심공동피고" -/
  f2 : w.actor = some .broker
  /-- [s11] 원문: "제1심공동피고의 중개로 이 사건 각 오피스텔에 관하여 임차인들과 임대차계약을 체결하였다" -/
  f3 : w.object = some .building
  /-- [s11] 원문: "원고는 이 사건 각 오피스텔의 소유자로서 제1심공동피고의 중개로 이 사건 각 오피스텔에 관하여 임차인들과 임대차계약을 체결하였다" -/
  f4 : w.victim = some .party
  /-- [s13] 원문: "보증금 반환 명목으로 돈을 교부받아 편취하거나, 원고가 일부 임차인들에 대한 임대차 종료에 따른 보증금 반환 명목으로 제1심공동피고에게 위탁한 돈을 횡령하는 불법행위" -/
  f5 : w.misappropriated = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "원고에게 손해를 발생시켰다" -/
  a1 : w.damage
  /-- [s13] 원문: "불법행위(이하 ‘이 사건 불법행위’라 한다)로, 원고에게 손해를 발생시켰다" -/
  a2 : w.causation

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.defendant = some .association ∧ Attributed w ∧ ObjectOk w ∧ Fault w ∧ w.victim = some .party ∧ w.damage ∧ w.causation := by
  exact ⟨hf.f1, Or.inl hf.f2, objectOk_of w hf.f3 (by simp [Obj.Covered]), Or.inl hf.f5, hf.f4, ha.a1, ha.a2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .association
    actor := some .broker
    object := some .building
    victim := some .party
    misappropriated := some true
    damage := True
    causation := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2025다217842-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s39] 원문: "새로운 임대차계약의 알선ㆍ중개를 위한 행위인지 여부를 심리ㆍ판단할 필요가 있다"

**미증명** (court_undetermined): 보증금 편취·횡령이 중개행위인지 결론을 내지 않고 환송 뒤 원심이 심리하도록 했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고가 하는 공제사업에 의한 공제" -/
  f1 : w.defendant = some .association
  /-- [s9] 원문: "개업공인중개사인 제1심공동피고" -/
  f2 : w.actor = some .broker
  /-- [s11] 원문: "제1심공동피고의 중개로 이 사건 각 오피스텔에 관하여 임차인들과 임대차계약을 체결하였다" -/
  f3 : w.object = some .building
  /-- [s11] 원문: "원고는 이 사건 각 오피스텔의 소유자로서 제1심공동피고의 중개로 이 사건 각 오피스텔에 관하여 임차인들과 임대차계약을 체결하였다" -/
  f4 : w.victim = some .party
  /-- [s13] 원문: "보증금 반환 명목으로 돈을 교부받아 편취하거나, 원고가 일부 임차인들에 대한 임대차 종료에 따른 보증금 반환 명목으로 제1심공동피고에게 위탁한 돈을 횡령하는 불법행위" -/
  f5 : w.misappropriated = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "원고에게 손해를 발생시켰다" -/
  a1 : w.damage
  /-- [s13] 원문: "불법행위(이하 ‘이 사건 불법행위’라 한다)로, 원고에게 손해를 발생시켰다" -/
  a2 : w.causation

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.defendant = some .association ∧ Attributed w ∧ ObjectOk w ∧ Fault w ∧ w.victim = some .party ∧ w.damage ∧ w.causation := by
  exact ⟨hf.f1, Or.inl hf.f2, objectOk_of w hf.f3 (by simp [Obj.Covered]), Or.inl hf.f5, hf.f4, ha.a1, ha.a2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .association
    actor := some .broker
    object := some .building
    victim := some .party
    misappropriated := some true
    damage := True
    causation := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Brokerage.Cases.C2025Da217842
