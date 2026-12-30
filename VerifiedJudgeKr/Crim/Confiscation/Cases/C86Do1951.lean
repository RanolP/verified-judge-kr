import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 1986-11-25 선고 86도1951 (특정범죄가중처벌등에관한법률위반,뇌물수수,뇌물공여)

원문: precedent-kr `형사/대법원/대법원_1986-11-25_86도1951.md` (sha256 `52810c2bbdb6f8c2…`).
문장 대장: `docs/confisc48/ledger/86도1951.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C86Do1951

namespace I1

/-!
## 쟁점 86도1951-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s14] 원문: "피고인들로부터 그 수뢰액 전부를 각 추징한 원심의 조치는 정당하고"

**미증명** (no_facts): 받은 돈을 다른 사람에게 뇌물로 준 몫도 추징하는지가 다툼이다. "수뢰한 돈을 소비하는 방법에 지나지 아니하므로"(s14)는 그 점에 관한 법원의 평가라서 flow = spentOwn, state = gone을 받으면 순환이다. 누구의 판단으로 어떤 취지에서 건넸는지를 말하는 인정사실이 없고, 건넨 사실도 "공여하였다 하더라도"라고 가정해 적었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "형법 제134조" -/
  f1 : w.basis = .bribe134
  /-- [s14] 원문: "피고인들이 각 뇌물로 받은 돈" -/
  f2 : w.asset = some .tangible ∨ w.asset = some .account
  /-- [s14] 원문: "피고인들이 각 뇌물로 받은 돈" -/
  f3 : w.link = some .bribeTaken
  /-- [s14] 원문: "그 수뢰의 주체는 어디까지나 각 피고인들이고" -/
  f4 : w.side = some .taker
  /-- [s9] 원문: "피고인들에 대한 이 사건 범죄사실을 인정하기에 넉넉하고" -/
  f5 : w.crimeFact = some .convicted

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .bribe134
    asset := some .tangible
    link := some .bribeTaken
    side := some .taker
    crimeFact := some .convicted }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C86Do1951
