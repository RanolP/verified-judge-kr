import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2009-08-20 선고 2009도4391 (특정범죄가중처벌등에관한법률위반(뇌물)(일부인정된죄명:뇌물수수)·뇌물수수)

원문: precedent-kr `형사/대법원/대법원_2009-08-20_2009도4391.md` (sha256 `f215a975dc127a5f…`).
문장 대장: `docs/confisc48/ledger/2009도4391.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2009Do4391

namespace I1

/-!
## 쟁점 2009도4391-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 없다
[s29] 원문: "추징의 대상이 되는 뇌물의 액수를 특정할 수 없는 경우에 해당한다고 보아 추징을 선고하여서는 안 될 것이다"

**미증명** (no_facts): 규칙으로 추징을 막으려면 quantifiable = some false가 필요하다. 액수를 특정할 수 없다는 것은 원심의 판단일 뿐이고(s23, s28), 이 법원은 바로 그 판단이 잘못이라며 4,000만 원 전액이 뇌물일 여지가 많다고 하고 파기했다(s31, s34, s35). 이 법원의 이유는 "원심이 범죄사실에서 특정할 수 없다고 한 이상 추징에서도 그래야 한다"(s28, s29)는 조건부 판단이다. 배척된 원심 판단은 인정사실로 쓸 수 없다. 범죄사실의 인정과 추징의 인정이 서로 맞아야 한다는 법리(s27)를 담는 어휘도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "형법 제134조" -/
  f1 : w.basis = .bribe134
  /-- [s11] 원문: "피고인이 그 직무에 관하여 뇌물을 수수하였다고 판단하였는바" -/
  f2 : w.link = some .bribeTaken
  /-- [s33] 원문: "피고인이 위 4,000만 원을 수회에 걸쳐 수수한 것이 아니라 이를 한꺼번에 수수한 점" -/
  f3 : w.side = some .taker
  /-- [s28] 원문: "1,000만 원을 추징하였는바" -/
  f4 : w.ordered = some 10000000

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .bribe134
    link := some .bribeTaken
    side := some .taker
    ordered := some 10000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2009Do4391
