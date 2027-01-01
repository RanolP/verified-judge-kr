import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 1984-04-10 선고 83도1850 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_1984-04-10_83도1850.md` (sha256 `a5d10101c449665e…`).
문장 대장: `docs/wage36/ledger/83도1850.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C83Do1850

namespace I1

/-!
## 쟁점 83도1850-1 — hold-out(사후 검증)

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s10] 원문: "근로기준법 제15조 소정의 사용자라 할 것이고"

**미증명** (circular): 다툰 점(피고인이 근로기준법 제15조의 사용자인가)에 대한 인정 "회사의 근로자에 관한 사항에 대하여 실질상 회사를 위하여 직무를 집행하여온 사실"은 제15조가 적은 사용자의 뜻(근로자에 관한 사항에 대하여 사업주를 위하여 행위하는 자)과 같은 말이다. 그것을 전제(actsForOwner)로 받으면 규칙이 하는 일이 없다. 지위도 "공동관리인 또는 상무"라고만 적혀 관리인의 권한(구 회사정리법 제53조)으로 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 소위를 근로기준법위반으로 의율한" -/
  f1 : w.charge = .lsa
  /-- [s10] 원문: "근로기준법 소정의 기일을 도과하였음이 분명하니" -/
  f2 : w.paidWithin14 = some false
  /-- [s10] 원문: "그 기일연장을 위하여 당사자 사이에 합의라도 하여야할 터인데 그러한 노력을 전혀 하지 아니한 채" -/
  f3 : w.extAgreed = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "위 회사의 근로자에 관한 사항에 대하여 실질상 회사를 위하여 직무를 집행하여온 사실이 인정되어" -/
  a1 : w.actsForOwner
  /-- [s10] 원문: "이 사건 퇴직금의 청산을 위하여 최선을 다하여야 할 뿐만 아니라 특별한 사정이 있어서 14일 이내에 의무를 이행하기가 어려우면 그 기일연장을 위하여 당사자 사이에 합의라도 하여야할 터인데 그러한 노력을 전혀 하지 아니한 채" -/
  a2 : ¬ w.bestEfforts

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paidWithin14 := some false
    extAgreed := some false
    actsForOwner := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C83Do1850
