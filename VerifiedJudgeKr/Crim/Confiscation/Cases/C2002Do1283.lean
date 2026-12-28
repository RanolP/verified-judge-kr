import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2002-06-14 선고 2002도1283 (특정범죄가중처벌등에관한법률위반(뇌물)·군무이탈·제3자뇌물취득)

원문: precedent-kr `형사/대법원/대법원_2002-06-14_2002도1283.md` (sha256 `420810392225d51d…`).
문장 대장: `docs/confisc48/ledger/2002도1283.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2002Do1283

namespace I1

/-!
## 쟁점 2002도1283-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s23] 원문: "필요적 추징에 관한 법리를 오해하여 심리를 다하지 아니한 위법이 있다"

**미증명** (court_undetermined): 받은 취지에 따라 건넨 부분은 빼고 추징해야 한다는 법리를 밝혔으나, 그런 부분이 있는지와 실질적으로 귀속된 이익이 얼마인지는 원심이 더 심리하도록 파기환송했다(s23). 전달했다는 것은 피고인의 주장과 상대방의 수사기관 진술로 소개되었을 뿐 이 법원이 인정한 사실이 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m5] 원문: "제134조" -/
  f1 : w.basis = .bribe134
  /-- [s27] 원문: "거액의 뇌물을 수수하였고" -/
  f2 : w.link = some .bribeTaken
  /-- [s27] 원문: "거액의 뇌물을 수수하였고" -/
  f3 : w.side = some .taker

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .bribe134
    link := some .bribeTaken
    side := some .taker }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2002Do1283
