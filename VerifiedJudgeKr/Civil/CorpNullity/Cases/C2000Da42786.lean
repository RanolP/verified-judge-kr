import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2003-02-26 선고 2000다42786 (신주발행무효확인)

원문: precedent-kr `민사/대법원/대법원_2003-02-26_2000다42786.md` (sha256 `86382a89f41f2c65…`).
문장 대장: `docs/corpnull429/ledger/2000다42786.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2000Da42786

namespace I1

/-!
## 쟁점 2000다42786-1 — 보정용

법원의 결론: 제소기간을 지켰다
[s12] 원문: "피고의 본안전 항변을 배척한 것은 정당하고"

**미증명** (no_facts): 판결문에 원래의 소를 낸 날이 없고, 신주의 발행일을 따로 적은 구절도 없다(1998. 5. 15.은 신주를 인수한 날로 적혀 있다). 그래서 6월 안의 제소(InPeriod)를 사실에서 끌어낼 수 없다. 원래의 소 제기 시를 기준으로 삼는다는 이 판결의 법리는 filedOn의 뜻에 들어 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "이 사건 신주발행은" -/
  f1 : w.act = some .shares
  /-- [m1] 원문: "상법 제429조" -/
  f2 : w.form = some .nullity

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .shares
    form := some .nullity }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2000다42786-2 — 보정용

법원의 결론: 원고적격이 있다
[s12] 원문: "피고의 본안전 항변을 배척한 것은 정당하고"

**미증명** (no_facts): 승계참가인이 주식을 양수했고 명의개서를 했다는 말은 피고의 본안전 항변을 소개하는 구절에만 나온다. 사실심 변론종결 전에 명의개서를 마쳤다는 인정 문장도 없다(s11은 일반 법리). 당사자 주장과 법리 문장은 전제로 쓸 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "이 사건 신주발행은" -/
  f1 : w.act = some .shares

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .shares }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2000다42786-3 — 보정용

법원의 결론: 무효사유가 있다(본안)
[s27] 원문: "원심이 이 사건 신주발행이 선량한 풍속 기타 사회질서에 반하여 현저히 불공정한 방법으로 이루어진 것으로서 무효라고 판단한 조치를 수긍할 수 있고"

**미증명** (no_facts): 순환: 현저하게 불공정한 방법(unfair)과 무효로 할 정도(gross)가 상고이유로 다툰 점이다. 자금 은닉과 유령회사 인수의 사실은 인정되었으나, 그 사실에서 이 두 평가를 끌어내는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "이 사건 신주발행은" -/
  f1 : w.act = some .shares
  /-- [s23] 원문: "피고 회사가 새로 발행한 신주 600만 1주(액면 총액 300억 5천 원)를 전부 인수하였고" -/
  f2 : w.subscribed = some true
  /-- [s24] 원문: "300억 5,000원을 신주납입대금으로 수령하였으며" -/
  f3 : w.paid = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .shares
    subscribed := some true
    paid := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.CorpNullity.Cases.C2000Da42786
