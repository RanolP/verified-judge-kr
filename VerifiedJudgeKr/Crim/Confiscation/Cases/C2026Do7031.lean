import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2026-10-08 선고 2026도7031 (부정경쟁방지및영업비밀보호에관한법률위반(영업비밀국외누설등)·업무상배임·부정경쟁방지및영업비밀보호에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_2026-10-08_2026도7031.md` (sha256 `5fc2cefa37b65d06…`).
문장 대장: `docs/confisc48/ledger/2026도7031.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2026Do7031

namespace I1

/-!
## 쟁점 2026도7031-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s37] 원문: "피고인 1이 지급받은 위 돈은 그 전부가 기소된 범죄행위의 보수로 얻은 재산으로서 범죄수익은닉규제법에 따른 추징의 대상이 된다고 보아야 한다"

**미증명** (rule_gap): 다툰 점은 급여 등 명목으로 받은 돈이 범죄행위의 보수인지다(원심은 부정했다). 이를 긍정하는 것은 이 법원의 판단 문장(s37)뿐이어서 w.link = some .reward를 받으면 순환이다. 판결이 쓴 기준(대가성으로 정하고 지급의 선후만으로 부정하지 않는다, 부수적·보조적 행위가 섞여도 전부가 보수다: s28, s29)을 사실에서 보수로 잇는 규칙이 Rules에 없다. 그 밖에 중대범죄에 해당하는 근거(별표나 법정형)와 몰수할 수 없는 때라는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s39] 원문: "범죄수익은닉규제법 제10조, 제8조 제1항 제1호의" -/
  f1 : w.basis = .poca
  /-- [s63] 원문: "피고인 1에 대한 공소사실(이유무죄 부분 제외)을 유죄로 판단하였다" -/
  f2 : w.crimeFact = some .convicted
  /-- [s36] 원문: "피고인 2로부터 급여 등 명목으로 10회에 걸쳐" -/
  f3 : w.side = some .taker
  /-- [s36] 원문: "합계 30,500,000원 및 미화 10,188달러를 지급받았다" -/
  f4 : w.flow = some .toDefendant

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .poca
    crimeFact := some .convicted
    side := some .taker
    flow := some .toDefendant }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2026Do7031
