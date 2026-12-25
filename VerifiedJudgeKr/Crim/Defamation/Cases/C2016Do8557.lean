import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2017-06-15 선고 2016도8557 (명예훼손)

원문: precedent-kr `형사/대법원/대법원_2017-06-15_2016도8557.md` (sha256 `3489ac0b864de15f…`).
문장 대장: `docs/defamation/ledger/2016도8557.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2016Do8557

namespace I1

/-!
## 쟁점 2016도8557-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진·절차 위법 등으로 파기환송)
[s24] 원문: "그런데도 ○○향교재단의 법적 성격 등에 관하여 나아가 살피지 아니한 채 그 판시와 같은 사정만을 들어 피고인들에 대한 이 사건 각 공소사실을 유죄로 판단한 원심판결에는 형법 제310조의 위법성조각사유에 대한 법리를 오해하여 필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 잘못이 있다."

**미증명** (court_undetermined): 향교재단의 성격을 더 살피지 않았다며(심리미진) 파기환송했다. 공익성은 '볼 여지'만 말해 결론을 내지 않았다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "적시한 주된 사실은 피해자가 대법원에서 무고죄로 유죄판결을 받았다는 취지로서 진실에 부합한다" -/
  a1 : w.mainPartTrue

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    mainPartTrue := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2016Do8557
