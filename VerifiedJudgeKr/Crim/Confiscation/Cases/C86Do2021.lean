import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 1986-12-23 선고 86도2021 (특정범죄가중처벌등에관한법률위반·뇌물수수)

원문: precedent-kr `형사/대법원/대법원_1986-12-23_86도2021.md` (sha256 `531ce8020b9a7dbf…`).
문장 대장: `docs/confisc48/ledger/86도2021.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C86Do2021

namespace I1

/-!
## 쟁점 86도2021-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s24] 원문: "원심이 그 가액상당을 수뢰자인 피고인으로부터 추징한 조치는 적법하고"

**미증명** (no_facts): 인정된 사실은 석 달 뒤 200만 원을 증뢰자의 은행구좌에 온라인으로 입금해 반환했다는 것이다(s21~s23). 돌려준 돈이 받았던 바로 그 돈인지가 다툼이므로 "바로 뇌물로 교부받았던 돈이었다고 인정하기 어려우니"(s24)에서 flow = returnedEquivalent나 state = gone을 받으면 순환이다. 받은 돈을 소비하거나 예금했다는 인정 구절은 따로 없고, 온라인 입금으로 반환한 사실에서 그것을 끌어내는 규칙도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m3] 원문: "형법 제134조" -/
  f1 : w.basis = .bribe134
  /-- [s22] 원문: "1985.6.초에 교부받은 뇌물 200만 상당액" -/
  f2 : w.link = some .bribeTaken
  /-- [s22] 원문: "1985.6.초에 교부받은 뇌물 200만 상당액" -/
  f3 : w.side = some .taker
  /-- [s12] 원문: "판시(다)의 범죄사실도 넉넉히 인정할 수 있고" -/
  f4 : w.crimeFact = some .convicted
  /-- [s22] 원문: "뇌물 200만 상당액" -/
  f5 : w.quantifiable = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .bribe134
    link := some .bribeTaken
    side := some .taker
    crimeFact := some .convicted
    quantifiable := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C86Do2021
