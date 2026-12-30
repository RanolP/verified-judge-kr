import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2017-10-26 선고 2017도11528 (공인중개사의업무및부동산거래신고에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_2017-10-26_2017도11528.md` (sha256 `d51d15b5725f4753…`).
문장 대장: `docs/broker33/ledger/2017도11528.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2017Do11528

namespace I1

/-!
## 쟁점 2017도11528-1 — 검증용(사후 검증)

법원의 결론: 금지행위에 해당한다(죄가 성립한다)
[s12] 원문: "구 공인중개사법상 공인중개사 자격증의 대여행위와 중개행위에 관한 법리를 오해한 잘못이 없다"

**미증명** (no_facts): 무자격자가 무엇을 거래하도록 어떤 알선을 했는지를 판결문이 적지 않아(원심의 "판시와 같은 사정"으로만 가리킴) 중개행위를 끌어낼 수 없다. 무자격자가 실질적으로 업무를 했고 그것이 중개행위라는 판단은 다투어진 점이어서 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "공인중개사 자격증을 대여함으로써 이 사건 공소사실 기재와 같이" -/
  f1 : w.charge = some .lending

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := some .lending }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2017Do11528
