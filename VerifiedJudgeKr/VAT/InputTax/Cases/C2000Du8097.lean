import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2001-08-24 선고 2000두8097 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-08-24_2000두8097.md` (sha256 `992a7a169d1e6573…`).
문장 대장: `docs/vat17/ledger/2000두8097.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2000Du8097

namespace I1

/-!
## 쟁점 2000두8097-1 — 보정용

법원의 결론: 매입세액을 공제한다
[s9] 원문: "원심의 위와 같은 판단은 수긍할 수 있고"

**미증명** (rule_conflict): 과세기간이 지난 뒤 교부받은 세금계산서도 거래사실이 확인되면 공제한다는 법리(s8, 85누398)로 결론을 냈다. 이 법리는 2002두5771 전원합의체가 변경했고 규칙에 넣지 않았다. 규칙의 WrongPeriod(과세기간 경과 후 작성)를 적용하면 반대 결론이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1995. 1. 31. 금 54,900,000원" -/
  f1 : w.supplyPeriod = some 19951
  /-- [s9] 원문: "그 과세기간이 경과한 후인 1997년 6월경에 비로소" -/
  f2 : w.issuedAfterPeriod = some true
  /-- [s9] 원문: "1997년 6월경에" -/
  f3 : w.issuedPeriod = some 19971
  /-- [s9] 원문: "실제로 이 사건 각 세금계산서 기재 내용과 같은 거래 및 그에 따른 부가가치세액의 거래징수가 있었을" -/
  f4 : w.supplied = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "실제로 이 사건 각 세금계산서 기재 내용과 같은 거래" -/
  a1 : w.confirmed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplyPeriod := some 19951
    issuedAfterPeriod := some true
    issuedPeriod := some 19971
    supplied := some true
    confirmed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2000Du8097
