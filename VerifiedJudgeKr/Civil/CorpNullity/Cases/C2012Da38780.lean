import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2012-11-29 선고 2012다38780 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2012-11-29_2012다38780.md` (sha256 `a3032aaedf30582e…`).
문장 대장: `docs/corpnull429/ledger/2012다38780.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2012Da38780

namespace I1

/-!
## 쟁점 2012다38780-1 — 검증용(사후 검증)

법원의 결론: 회사에 대한 관계에서 주식 양수인이 주주다
[s21] 원문: "소외 1은 원고에게 이 사건 주식을 양도하고서도 그에 관하여 제3자대항요건을 구비하여 주지 아니한 상태에서 피고에게 이 사건 주식을 다시 이중으로 양도하였고"

**미증명** (no_facts): 회사 성립일이나 6월이 경과했다는 인정이 판결문에 없어 제335조 제3항의 제한에 걸리지 않는다는 결론이 나오지 않는다. 대법원은 주식양도계약만으로 양수인이 주주가 된다는 법리(s13)를 6월 요건을 말하지 않고 적용했다. 양도의 합의와 주권 미발행만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "그 무렵 소외 1로부터 이 사건 주식을 양도받았고" -/
  f1 : w.transferMade = some true
  /-- [s12] 원문: "소외 1의 주권발행 전 주식의 이중양도행위" -/
  f2 : w.certIssued = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.transferMade = some true ∧ w.certIssued = some false := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferMade := some true
    certIssued := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2012다38780-2 — 검증용(사후 검증)

법원의 결론: 회사에 대하여 주주권을 행사할 수 없다
[s21] 원문: "원고가 진일운수에 대한 관계에서 위 명의개서된 주식에 관하여 주주로서의 권리를 제대로 행사할 수 없게 된 이상"

**미증명** (no_facts): 원고가 명의개서를 청구했다가 부당하게 거절당한 일이 없다는 인정이 판결문에 없다. 규칙은 그 경우 명부에 없어도 주주권 행사를 허용하므로 행사할 수 없다는 결론 전체는 나오지 않는다. 주주명부에 원고가 적혀 있지 않다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "이 사건 주식 중 소외 1 명의의 주식 3,100주를 소외 1이 그들 부부의 아들인 소외 2 앞으로 직접 증여하는 것처럼 증여계약서를 작성하고 진일운수로부터 소외 2의 명의로 주주명의개서를 받은 사실" -/
  f1 : w.onRegister = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ (w.onRegister = some true) := by
  simp [hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    onRegister := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C2012Da38780
