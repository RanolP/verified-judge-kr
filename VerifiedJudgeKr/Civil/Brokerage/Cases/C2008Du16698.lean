import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2009-02-12 선고 2008두16698 (업무정지처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2009-02-12_2008두16698.md` (sha256 `71063bb52c671a8c…`).
문장 대장: `docs/broker33/ledger/2008두16698.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2008Du16698

namespace I1

/-!
## 쟁점 2008두16698-1 — 보정용

법원의 결론: 등록취소·업무정지 처분이 적법하다
[s14] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: sign_and_seal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 거래계약서에 날인을 하지 않은 것은 공인중개사법 제39조 제1항 제9호의 업무정지사유로" -/
  f1 : w.ground = some .noSignature
  /-- [s13] 원문: "원고가 이 사건 거래계약서에 날인을 하지 않은 것" -/
  f2 : w.sealed = some false

theorem holding (w : World) (hf : Findings w) : GroundMet w := by
  exact by simp only [GroundMet, hf.f1]; exact Or.inr hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .noSignature
    sealed := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2008두16698-2 — 보정용

법원의 결론: 등록취소·업무정지 처분이 적법하다
[s18] 원문: "재량권 일탈·남용에 관한 법리오해, 공인중개사법 내지 공인중개사법시행규칙의 헌법 위반 등의 위법이 없다"

**미증명** (vocab_gap): 순환: 재량권 일탈·남용이 다투어진 바로 그 점이어서 ¬ w.abuse를 전제로 받을 수 없고, 사실에서 끌어낼 규칙이 없다. 정지기간도 3월을 반으로 감경했다고만 하여 개월 수(자연수)로 옮길 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 거래계약서에 날인을 하지 않은 것은 공인중개사법 제39조 제1항 제9호의 업무정지사유로" -/
  f1 : w.ground = some .noSignature
  /-- [s13] 원문: "원고가 이 사건 거래계약서에 날인을 하지 않은 것" -/
  f2 : w.sealed = some false
  /-- [s16] 원문: "3월의 업무정지기간을 가중하지 아니하고 오히려 이를 반으로 감경하여 이 사건 처분을 한" -/
  f3 : w.sanction = some .suspend

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : GroundMet w ∧ w.sanction = some .suspend := by
  exact ⟨by simp only [GroundMet, hf.f1]; exact Or.inr hf.f2, hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .noSignature
    sealed := some false
    sanction := some .suspend }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Brokerage.Cases.C2008Du16698
