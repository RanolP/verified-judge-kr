import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2023-06-01 선고 2021두30679 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2023-06-01_2021두30679.md` (sha256 `f9644ac0466fc6aa…`).
문장 대장: `docs/cit52/ledger/2021두30679.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2021Du30679

namespace I1

/-!
## 쟁점 2021두30679-1 — 검증용(사후 검증)

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s25] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (circular): 다툰 점은 제1상표의 사용료를 받지 않은 것이 경제적 합리성을 결했는지 하나인데, 그 답을 법원의 판단 그대로 전제로 받고 있었다. 거기서 결론까지는 부인의 요건(¬ rational) 하나를 부정하는 것뿐이고 인정사실은 하나도 결론에 쓰이지 않는다. 법원이 든 사정은 여러 사정을 종합한 것이어서 조문이나 다른 판결의 규칙으로 합리성을 끌어낼 수 없다. 사용료를 받지 않았으므로 유형(무상 제공)에는 해당하고, 합리성 말고 결론을 세울 다른 길이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2018. 12. 24. 법률 제16008호로 개정되기 전의 것) 제52조" -/
  f1 : w.lawBefore = some 16008
  /-- [m1] 원문: "구 법인세법 시행령(2013. 2. 15. 대통령령 제24357호로 개정되기 전의 것) 제88조 제1항" -/
  f2 : w.decreeBefore = some 24357
  /-- [s11] 원문: "원고의 계열회사인 롯데지알에스 주식회사" -/
  f3 : Tie.groupAffiliate none ∈ w.tiesFromTaxpayer
  /-- [s11] 원문: "이 사건 제1상표를 사용하였으나, 이에 대하여 원고는 한국 롯데리아로부터 상표권 사용료를 지급받지 않았다" -/
  f4 : w.form = .lending
  /-- [s11] 원문: "원고는 한국 롯데리아로부터 상표권 사용료를 지급받지 않았다" -/
  f5 : w.price = 0

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "원고가 이 사건 과세기간 동안 한국 롯데리아로부터 이 사건 제1상표에 대한 상표권 사용료를 지급받지 않은 것이 경제적 합리성을 결여한 비정상적인 거래행위로서 부당행위계산 부인의 대상에 해당하지 않는다는 취지로 판단하였다" -/
  a1 : w.rational

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 16008
    decreeBefore := some 24357
    form := .lending
    price := 0
    tiesFromTaxpayer := [.groupAffiliate none]
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2021두30679-2 — 검증용(사후 검증)

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s28] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (circular): 다툰 점은 제2상표의 사용료를 따로 받지 않은 것이 경제적 합리성을 결했는지 하나인데, 그 답을 법원의 판단 그대로 전제로 받고 있었다. 거기서 결론까지는 부인의 요건(¬ rational) 하나를 부정하는 것뿐이고 인정사실은 하나도 결론에 쓰이지 않는다. 법원이 든 사정은 여러 사정을 종합한 것이어서 조문이나 다른 판결의 규칙으로 합리성을 끌어낼 수 없다. 경영관리수수료에 사용료가 포함되어 있다는 판단(s27)은 금액을 말하지 않아 시가보다 낮지 않다는 것까지 가지 못한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2018. 12. 24. 법률 제16008호로 개정되기 전의 것) 제52조" -/
  f1 : w.lawBefore = some 16008
  /-- [m1] 원문: "구 법인세법 시행령(2013. 2. 15. 대통령령 제24357호로 개정되기 전의 것) 제88조 제1항" -/
  f2 : w.decreeBefore = some 24357
  /-- [s13] 원문: "원고의 계열회사인 롯데디에프글로벌 주식회사, 롯데디에프리테일 주식회사, 주식회사 부산롯데호텔" -/
  f3 : Tie.groupAffiliate none ∈ w.tiesFromTaxpayer
  /-- [s13] 원문: "이 사건 과세기간 동안 이 사건 제2상표를 사용하였다" -/
  f4 : w.form = .lending

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s27] 원문: "원고가 이 사건 과세기간 동안 이 사건 제2상표에 대한 상표권 사용료 명목의 금원을 별도로 지급받지 않은 것이 경제적 합리성을 결여한 비정상적인 거래행위로서 부당행위계산 부인의 대상에 해당하지 않는다는 취지로 판단하였다" -/
  a1 : w.rational

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 16008
    decreeBefore := some 24357
    form := .lending
    tiesFromTaxpayer := [.groupAffiliate none]
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2021Du30679
