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

**미증명** (vocab_gap): 순환을 피해 미증명으로 둔다. 다툰 점은 압수된 수표·현금이 유죄로 인정된 범행에 제공하려고 한 물건인지 하나다. 이 물건을 "유죄로 인정된 범죄가 아닌 다른 범죄에 쓰려고 준비했다"(.preparedOther)로 옮기면 s12의 판단을 되풀이한다. 유죄 범행이 이미 송금한 것들이고 이 물건은 송금하지 못한 것이라는 원자 사실에서 이를 끌어내는 어휘와 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "형법 제48조 제1항 제1호 소정의" -/
  f1 : w.basis = .code48
  /-- [s12] 원문: "각 자기앞수표 또는 현금인 사실을 알 수 있고" -/
  f2 : w.asset = some .tangible

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .code48
    asset := some .tangible }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2007Do10034
