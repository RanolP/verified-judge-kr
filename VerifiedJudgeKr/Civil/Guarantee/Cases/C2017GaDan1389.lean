import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 창원지방법원 밀양지원 2017-11-29 선고 2017가단1389 (물품대금)

원문: precedent-kr `민사/하급심/창원지방법원 밀양지원_2017-11-29_2017가단1389.md` (sha256 `0c341ba375511c3b…`).
문장 대장: `docs/guar428/ledger/2017가단1389.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2017GaDan1389

namespace I1

/-!
## 쟁점 2017가단1389-1 — hold-out(사후 검증)

법원의 결론: 방식 때문에 무효가 되지 않는다
[s20] 원문: "피고가 이 사건 물품대금 채무에 대해 연대보증을 하였다고 봄이 상당하다"

**미증명** (other): 순환. 다툰 점이 보증한다는 명문의 기재가 없는 계약서에 보증의 의사가 표시되었는지이고, 법원의 답은 평가 술어 expresses와 같다. 직원이 피고에게서 권한을 받았다는 구절도 이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "이 사건 계약서의 연대보증인란에 피고 명판과 인장을 날인한 사실" -/
  f1 : w.writing = true
  /-- [s20] 원문: "피고의 직원 소외 1 또는 소외 1로부터 허락을 받은 ○○건설의 직원 소외 2가 이 사건 계약서의 연대보증인란에 피고 명판과 인장을 날인한 사실" -/
  f2 : w.sealMark = .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    writing := true
    sealMark := .other }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017가단1389-2 — hold-out(사후 검증)

법원의 결론: 통지의무 위반을 이유로 면하거나 줄지 않는다
[s28] 원문: "원고의 주채무 불이행에 관한 통지의무 해태와 피고 주장의 손해 사이에 인과관계가 있다고 볼 수 없다"

**미증명** (other): 순환. 법원의 답(통지의무 해태와 손해 사이에 인과관계가 없다)은 평가 술어 loss의 부정과 같다. 그 바탕이 된 사실(이행기 2017. 1. 31., 통지할 수 있는 말일 2017. 4. 30., 보증인이 공사잔대금을 지급한 날 2017. 3. 14.)은 규칙에 손해가 생긴 날의 어휘가 없어 옮길 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "피고가 이 사건 물품대금 채무에 대해 연대보증을 하였다" -/
  f1 : w.personal = true
  /-- [s20] 원문: "이 사건 물품대금 채무에 대해" -/
  f2 : w.moneyDebt = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    personal := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Guarantee.Cases.C2017GaDan1389
