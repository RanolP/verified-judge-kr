import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2021-07-21 선고 2020도10970 (폐기물관리법위반)

원문: precedent-kr `형사/대법원/대법원_2021-07-21_2020도10970.md` (sha256 `13c0fc3cfd1ee7a3…`).
문장 대장: `docs/confisc48/ledger/2020도10970.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2020Do10970

namespace I1

/-!
## 쟁점 2020도10970-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s15] 원문: "필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 배출업체로부터 받은 돈이 불법 매립을 전제로 수수되었는지를 원심이 심리하지 않았다고 하여 환송했다(s14, s15). 범죄행위로 취득한 것인지의 결론은 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "형법 제48조 소정의 몰수ㆍ추징의 대상으로 보기 위해서는" -/
  f1 : w.basis = .code48

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .code48 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2020Do10970
