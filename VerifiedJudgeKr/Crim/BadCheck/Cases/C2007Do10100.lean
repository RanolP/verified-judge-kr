import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2008-02-14 선고 2007도10100 (부정수표단속법위반·위조유가증권행사·성매매알선등행위의처벌에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_2008-02-14_2007도10100.md` (sha256 `7a5cd92fc19cf5d9…`).
문장 대장: `docs/badcheck2/ledger/2007도10100.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2007Do10100

namespace I1

/-!
## 쟁점 2007도10100-1 — 검증용(사후 검증)

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s9] 원문: "공소사실 중 부정수표단속법위반의 점을 유죄로 인정한 결론에 있어서는 옳으므로"

**미증명** (no_facts): 규칙도 행사할 목적을 요구하지 않아 법리는 판결과 같다. 그러나 어떤 방법으로 위조했는지(권한 없는 작성인지 보충권을 넘은 보충인지)와 위조의 고의를 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제5조" -/
  f1 : w.charge = .forgery

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .forgery }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C2007Do10100
