import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1985-07-23 선고 85누392 (제2차납세의무자지정처분취소등)

원문: precedent-kr `세무/대법원/대법원_1985-07-23_85누392.md` (sha256 `17c5da15d91cd3ef…`).
문장 대장: `docs/nts39/ledger/85누392.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C85Nu392

namespace I1

/-!
## 쟁점 85누392-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s14] 원문: "원고를 국세기본법상의 제2차 납세의무자로 볼 수 없다는 원심조처는 정당하게 시인되고"

**미증명** (rule_gap): 판단 전제였던 ¬ Transferee w(s14 "시행령 제22조 소정의 사업양수인에 해당한다고 보기에는 어렵다")는 이 쟁점의 결론을 규칙의 파생 술어 그대로 받은 것이라 뺐다. 판결문이 따로 말하는 사실은 사업에 관한 부채 275,431,572원을 양도·양수에서 제외했다는 것(s12)인데, 부채 제외에서 ¬ w.comprehensive를 끌어내는 규칙이나 사실 필드가 없다(comprehensive는 평가 술어다). 또 뺀 부채가 미지급금이 아니라는 말이 판결문에 없다(당시 시행령 제22조는 미지급금을 빼고 넘겨도 포괄승계로 봄).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고는 1982.11.22 소외 주식회사 금성제약으로부터 위 회사의 의약품제조허가와 안양공장에 설치된 기계시설등 재산을 금 220,000,000원에 평가하여 양수하고" -/
  f1 : w.transferDate = 19821122

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := 19821122 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C85Nu392
