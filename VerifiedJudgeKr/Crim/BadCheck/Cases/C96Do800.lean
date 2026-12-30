import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1996-05-10 선고 96도800 (특정경제범죄가중처벌등에관한법률위반(사기)·부정수표단속법위반·사문서위조·위조사문서행사)

원문: precedent-kr `형사/대법원/대법원_1996-05-10_96도800.md` (sha256 `69f63766ac4bb920…`).
문장 대장: `docs/badcheck2/ledger/96도800.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C96Do800

namespace I1

/-!
## 쟁점 96도800-1 — 보정용

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s16] 원문: "이와 같은 견해 아래 서 있는 원심판결에 법령적용의 잘못이 없다."

**미증명** (no_facts): 발행일, 제시, 지급거절, 예견과 확정판결의 날짜 등 수표에 관한 사실이 판결문에 하나도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .dishonor }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C96Do800
