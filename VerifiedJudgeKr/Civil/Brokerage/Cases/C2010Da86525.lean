import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2012-06-14 선고 2010다86525 (부당이득금반환)

원문: precedent-kr `민사/대법원/대법원_2012-06-14_2010다86525.md` (sha256 `5844b8fbb2b89bc8…`).
문장 대장: `docs/broker33/ledger/2010다86525.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2010Da86525

namespace I1

/-!
## 쟁점 2010다86525-1 — 보정용

법원의 결론: 보수 약정이 무효가 아니다
[s12] 원문: "원·피고 사이의 수수료 지급약정이 강행법규에 위배된다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: casual_not_business, casual_once
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "중개사무소 개설등록을 하지 아니한 채" -/
  f2 : w.registered = some false
  /-- [s11] 원문: "공인중개사 자격이 없는 피고" -/
  f3 : w.licensed = some false
  /-- [s11] 원문: "원고가 2002. 12. 3.경 소외인으로부터 이 사건 각 부동산을 직접 매수하려고 하였으나 거절당하자 자신의 중학교 동기이자 소외인의 친구인 피고에게 도와달라고 요청한 사실" -/
  f4 : w.requested = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "우연한 기회에 친구의 부탁으로 친구들 사이의 부동산중개를 한 차례 하게 된 것" -/
  a1 : w.pattern = some .casualOnce

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ AgreementVoid w := by
  exact not_agreementVoid_of_once w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    pattern := some .casualOnce
    registered := some false
    licensed := some false
    requested := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2010Da86525
