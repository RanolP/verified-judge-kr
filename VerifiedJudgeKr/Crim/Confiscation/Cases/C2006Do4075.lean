import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2006-09-14 선고 2006도4075 (특정범죄가중처벌등에관한법률위반(절도))

원문: precedent-kr `형사/대법원/대법원_2006-09-14_2006도4075.md` (sha256 `b943561aafab0228…`).
문장 대장: `docs/confisc48/ledger/2006도4075.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2006Do4075

namespace I1

/-!
## 쟁점 2006도4075-1 — 보정용

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s12] 원문: "이를 몰수한 제1심판결을 그대로 유지한 조치는 옳고"

**미증명** (no_facts): 쟁점은 절취품을 실어 나른 승용차가 범죄행위에 제공한 물건인가이다. 규칙은 착수 전·종료 후의 사용에 실질적 기여(contributed)라는 판단을 요구한다. 이 법원은 그 기준을 법리로만 말했고(s10), 사안에 대해서는 장물 운반에 사용한 자동차이므로 제공한 물건이라고 결론지었을 뿐이다(s11). 그 결론에서 contributed를 받으면 순환이다. 부피와 운반 곤란이라는 사실에서 기여를 끌어내는 규칙은 없다. 또 형법 제48조로 하는 몰수에는 ¬ SpecialExcludes(특별법이 그 재산을 달리 정하지 않았다)도 있어야 하는데, 특별법과의 관계를 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "형법 제48조 제1항 제1호 소정의 범죄행위에 제공한 물건" -/
  f1 : w.basis = .code48
  /-- [s8] 원문: "2005. 7. 1. 서울 구로구 구로동 소재" -/
  f2 : w.crimeDate = some 20050701
  /-- [s11] 원문: "자신의 소나타 승용차(증 제1호)" -/
  f3 : w.asset = some .tangible
  /-- [s11] 원문: "절취하여 이를 자신의 소나타 승용차(증 제1호)에 싣고 갔고" -/
  f4 : w.link = some .usedAround
  /-- [s11] 원문: "자신의 소나타 승용차" -/
  f5 : w.owner = some .defendant
  /-- [s8] 원문: "원심의 위와 같은 상습성 인정은 수긍이 되고" -/
  f6 : w.crimeFact = some .convicted
  /-- [s11] 원문: "승용차(증 제1호)" -/
  f7 : w.state = some .present

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    crimeDate := some 20050701
    asset := some .tangible
    link := some .usedAround
    owner := some .defendant
    crimeFact := some .convicted
    state := some .present }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2006Do4075
