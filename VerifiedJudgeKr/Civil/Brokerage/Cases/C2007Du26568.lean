import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2008-05-29 선고 2007두26568 (부동산중개업등록취소처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2008-05-29_2007두26568.md` (sha256 `402cf903a0f4a2f9…`).
문장 대장: `docs/broker33/ledger/2007두26568.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2007Du26568

namespace I1

/-!
## 쟁점 2007두26568-1 — 보정용

법원의 결론: 등록취소·업무정지 처분이 위법하다
[s11] 원문: "피고의 이 사건 처분이 적법하다고 판단하고 말았으니, 이러한 원심판결에는 법상의 중개사무소 개설등록 결격사유에 관한 법리를 오해한 위법이 있고"

이 판결이 스스로 세운 법리로 증명함: vicarious_fine
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "법 제10조 제1항 제11호 소정의 중개사무소 등록결격자에 해당한다고 보아, 원고의 중개사무소 개설등록을 취소한 피고의 이 사건 처분" -/
  f1 : w.ground = some .finedUnderAct
  /-- [s7] 원문: "중개업자인 원고가 법 제50조의 양벌규정에 의하여 벌금형의 선고를 받고" -/
  f2 : w.finedVicariously = some true

theorem holding (w : World) (hf : Findings w) : ¬ SanctionBase w := by
  intro h
  have g := h.1
  simp only [GroundMet, hf.f1] at g
  exact not_fined_of_vicarious w hf.f2 g

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .finedUnderAct
    finedVicariously := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2007Du26568
