import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2013-06-27 선고 2012다102940 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2013-06-27_2012다102940.md` (sha256 `520c426926ae2821…`).
문장 대장: `docs/broker33/ledger/2012다102940.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2012Da102940

namespace I1

/-!
## 쟁점 2012다102940-1 — 보정용

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임) 또는 중개보조원 자신의 불법행위책임이 있다
[s16] 원문: "이러한 행위는 원·피고 사이의 중개계약 본지에 따른 중개행위에 포함된다고 할 것이다"

**미증명** (vocab_gap): 순환: 계약 체결 뒤의 관여가 중개행위인지가 쟁점인데, 규칙은 이행의 주선이 예정되어 있었다는 평가(followThroughPlanned)를 요구하고 그 평가가 곧 다투어진 결론이다. 이를 끌어낼 값 필드가 없다
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 아파트에 관하여 소외인 명의의 소유권이전등기가 되어 있지 아니하여" -/
  f1 : w.object = some .building
  /-- [s12] 원문: "공인중개사인 피고는 원고로부터 임대차중개를 의뢰받고 2010. 12. 14. 원고와 소외인 사이의 임대차계약(이하 ‘이 사건 임대차계약’이라고 한다)을 중개한 사실" -/
  f2 : w.dealRole = some .intermediary
  /-- [s13] 원문: "원고는 2010. 12. 21. 피고로부터 “소외인 앞으로 소유권이전등기를 마칠 서류가 모두 준비되었다.”는 연락을 받고, 피고와 함께 대구은행 형곡지점에 가서 소외인에게 임대차보증금 잔금으로 9,000만 원을 지급한 사실" -/
  f3 : w.stage = some .performance

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.followThroughPlanned → BrokerageAct w := by
  exact fun h => ⟨objectOk_of w hf.f1 (by simp [Obj.Covered]), hf.f2, Or.inr (Or.inl ⟨hf.f3, h⟩)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    dealRole := some .intermediary
    stage := some .performance }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2012다102940-2 — 보정용

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임) 또는 중개보조원 자신의 불법행위책임이 있다
[s18] 원문: "피고의 위와 같은 행위는 공인중개사법 제30조 제1항이 정한 중개업자가 중개행위를 함에 있어서 고의 또는 과실로 거래당사자에게 재산상의 손해를 발생하게 한 때에 해당한다고 봄이 상당하다"

**미증명** (vocab_gap): 순환: 주의의무를 다하지 못했는지가 쟁점인데, 잔금을 앞당겨 치르게 하고 소유권이전등기와 전세권설정등기를 함께 신청하게 하는 등의 조치를 하지 않았다는 사실을 옮길 값 필드가 없어 negligent나 otherBreach를 전제로 받아야 한다. 계약 체결 뒤의 행위가 중개행위라는 점도 쟁점 1에서 다투어졌다
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 아파트에 관하여 소외인 명의의 소유권이전등기가 되어 있지 아니하여" -/
  f1 : w.object = some .building
  /-- [s12] 원문: "공인중개사인 피고는 원고로부터 임대차중개를 의뢰받고 2010. 12. 14. 원고와 소외인 사이의 임대차계약(이하 ‘이 사건 임대차계약’이라고 한다)을 중개한 사실" -/
  f2 : w.dealRole = some .intermediary
  /-- [s13] 원문: "원고는 2010. 12. 21. 피고로부터 “소외인 앞으로 소유권이전등기를 마칠 서류가 모두 준비되었다.”는 연락을 받고, 피고와 함께 대구은행 형곡지점에 가서 소외인에게 임대차보증금 잔금으로 9,000만 원을 지급한 사실" -/
  f3 : w.stage = some .performance
  /-- [s16] 원문: "원고의 의뢰를 받은 중개업자인 피고는" -/
  f4 : w.defendant = some .broker
  /-- [s17] 원문: "당초 정한 지급기일에 앞서 임대차보증금 잔금을 지급하도록 주선하였으며" -/
  f5 : w.actor = some .broker
  /-- [s13] 원문: "피고와 함께 대구은행 형곡지점에 가서 소외인에게 임대차보증금 잔금으로 9,000만 원을 지급한 사실" -/
  f6 : w.victim = some .party

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "원고는 보증금 중 일부를 회수하지 못하는 손해를 입었다" -/
  a1 : w.damage
  /-- [s17] 원문: "그 결과 원고는 보증금 중 일부를 회수하지 못하는 손해를 입었다" -/
  a2 : w.causation

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.followThroughPlanned → w.negligent → BrokerLiable w := by
  exact fun h n => ⟨hf.f4, Or.inl ⟨Or.inl hf.f5, Or.inl ⟨objectOk_of w hf.f1 (by simp [Obj.Covered]), hf.f2, Or.inr (Or.inl ⟨hf.f3, h⟩)⟩,
    Or.inr (Or.inr n), hf.f6, ha.a1, ha.a2⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    dealRole := some .intermediary
    stage := some .performance
    defendant := some .broker
    actor := some .broker
    victim := some .party
    damage := True
    causation := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Brokerage.Cases.C2012Da102940
