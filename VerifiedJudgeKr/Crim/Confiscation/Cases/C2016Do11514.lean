import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2016-11-25 선고 2016도11514 (변호사법위반·위증)

원문: precedent-kr `형사/대법원/대법원_2016-11-25_2016도11514.md` (sha256 `b1883feba78bec83…`).
문장 대장: `docs/confisc48/ledger/2016도11514.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2016Do11514

namespace I1

/-!
## 쟁점 2016도11514-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s18] 원문: "추징액 산정에 관한 법리를 오해하여 필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 피고인 1이 부가가치세를 납부함으로써 피고인 2에게 추징의 대상이 되는 이익이 생겼는지 심리를 다하지 않았다고 하여 파기환송했다(s17, s18). 이익이 있는지는 정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "변호사법 제34조 제3항, 제109조, 제116조" -/
  f1 : w.basis = .attorney116

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .attorney116 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2016Do11514
