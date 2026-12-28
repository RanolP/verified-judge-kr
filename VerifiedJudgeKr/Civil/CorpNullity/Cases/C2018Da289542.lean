import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2019-04-03 선고 2018다289542 (전환사채및신주발행무효확인)

원문: precedent-kr `민사/대법원/대법원_2019-04-03_2018다289542.md` (sha256 `61b074b343df169c…`).
문장 대장: `docs/corpnull429/ledger/2018다289542.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2018Da289542

namespace I1

/-!
## 쟁점 2018다289542-1 — 보정용

법원의 결론: 주주의 신주인수권을 침해했다
[s27] 원문: "원고들을 비롯한 기존 주주의 신주인수권을 침해한 것이고"

**미증명** (no_facts): 순환: 자금조달의 필요성 등 정관이 정한 사유(articlesBasis)와 경영상 필요(businessNeed)가 있었는지가 바로 다툰 점이다. 이를 부정한 평가를 전제로 받지 않으면 제3자배정이라는 부분만 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "이 사건 신주발행은" -/
  f1 : w.act = some .shares
  /-- [s27] 원문: "제3자 배정방식으로 이루어진 것" -/
  f2 : w.offeredProRata = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ThirdParty w := by
  exact hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .shares
    offeredProRata := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2018다289542-2 — 보정용

법원의 결론: 무효사유가 있다(본안)
[s27] 원문: "이 사건 신주발행이 무효라고 판단한 것은 정당하다"

**미증명** (no_facts): 순환: 신주인수권 침해의 전제인 정관상 사유·경영상 필요, 현저한 불공정, 지배권에 대한 중대한 영향(gross)이 모두 다툰 점에 대한 법원의 평가다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "이 사건 신주발행은" -/
  f1 : w.act = some .shares
  /-- [s27] 원문: "제3자 배정방식으로 이루어진 것" -/
  f2 : w.offeredProRata = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : IssuanceAct w ∧ ThirdParty w := by
  exact ⟨Or.inl hf.f1, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .shares
    offeredProRata := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C2018Da289542
