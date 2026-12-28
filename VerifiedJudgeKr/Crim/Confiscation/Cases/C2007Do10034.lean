import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2008-02-14 선고 2007도10034 (외국환거래법위반)

원문: precedent-kr `형사/대법원/대법원_2008-02-14_2007도10034.md` (sha256 `5761024799bb8943…`).
문장 대장: `docs/confisc48/ledger/2007도10034.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2007Do10034

namespace I1

/-!
## 쟁점 2007도10034-1 — 보정용

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 없다
[s12] 원문: "피고인으로부터 이 사건 압수물을 몰수할 수 없다"

이 판결이 스스로 세운 법리로 증명함: intended_same_crime
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "형법 제48조 제1항 제1호 소정의" -/
  f1 : w.basis = .code48
  /-- [s12] 원문: "각 자기앞수표 또는 현금인 사실을 알 수 있고" -/
  f2 : w.asset = some .tangible
  /-- [s12] 원문: "위 각 외국환거래법위반의 범행과 같은 방법으로 중국 교통은행의 계좌로 송금하려고 하였으나 미처 송금하지 못하고 소지하고 있던" -/
  f3 : w.link = some .preparedOther

theorem holding (w : World) (hf : Findings w) : ¬ Confiscable w := by
  apply not_confiscable_of_object
  simp [ObjectOk, Provided, Obtained, hf.f1, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .code48
    asset := some .tangible
    link := some .preparedOther }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2007Do10034
