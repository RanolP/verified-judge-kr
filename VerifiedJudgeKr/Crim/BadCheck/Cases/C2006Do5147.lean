import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2006-10-26 선고 2006도5147 (증권거래법위반·상법위반·공정증서원본불실기재·불실기재공정증서원본행사·근로기준법위반·공문서위조·위조공문서행사·여권불실기재미수·특정경제범죄가중처벌등에관한법률위반(배임)·무고·부정수표단속법위반·특정경제범죄가중처벌등에관한법률위반(횡령)·사기·조세범처벌법위반)

원문: precedent-kr `형사/대법원/대법원_2006-10-26_2006도5147.md` (sha256 `dead3e37d8a4b5aa…`).
문장 대장: `docs/badcheck2/ledger/2006도5147.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2006Do5147

namespace I1

/-!
## 쟁점 2006도5147-1 — 검증용(사후 검증)

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s25] 원문: "부정수표단속법 제2조 제2항 소정의 ‘예금부족으로 인하여’ 지급되지 아니한 것으로 볼 수는 없다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: actual_cause, listed_causes_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s21] 원문: "사고신고서를 제출하여 위 당좌수표의 지급정지를 의뢰함으로써 위 당좌수표의 지급이 거절된 사실" -/
  f2 : w.refusal = some .other

theorem holding (w : World) (hf : Findings w) : ¬ Offense w := by
  exact not_offense_of_other_cause w hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    refusal := some .other }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C2006Do5147
