import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2007-04-26 선고 2005두10545 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-04-26_2005두10545.md` (sha256 `ffad9853d2a4e0fb…`).
문장 대장: `docs/cit52/ledger/2005두10545.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2005Du10545

namespace I1

/-!
## 쟁점 2005두10545-1 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s10] 원문: "법인세법 소정의 부당행위계산 부인의 대상에 해당한다고 보기는 어렵다고 판단하였는바, 관계 법령과 기록에 비추어 살펴보면 위와 같은 원심판단은 정당한 것으로 수긍이 가고"

**미증명** (circular): 다툰 점은 부동산을 감정평가액의 약 95%로 매도한 것이 경제적 합리성을 결했는지 하나인데, 그 답을 법원의 판단 그대로 전제로 받고 있었다. 거기서 결론까지는 부인의 요건(¬ rational) 하나를 부정하는 것뿐이고 인정사실은 하나도 쓰지 않는다. 법원이 든 사정은 "제반 사정을 종합"한 것이어서 조문이나 다른 판결의 규칙으로 합리성을 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 법인세법(2001. 12. 31. 법률 제6558호로 개정되기 전의 것) 제52조" -/
  f1 : w.lawBefore = some 6558
  /-- [m3] 원문: "구 법인세법 시행령(2001. 12. 31. 대통령령 제17457호로 개정되기 전의 것) 제88조 제1항 제3호" -/
  f2 : w.decreeBefore = some 17457
  /-- [s10] 원문: "대신생명보험이 대신증권에게 이 사건 부동산을 감정평가액의 약 95% 정도의 가격으로 매도한 행위" -/
  f3 : w.form = .transfer
  /-- [s10] 원문: "이 사건 부동산을" -/
  f4 : w.asset = .other

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "건전한 사회통념이나 상관행에 비추어 경제적 합리성을 결여한 비정상적인 행위로서 법인세법 소정의 부당행위계산 부인의 대상에 해당한다고 보기는 어렵다" -/
  a1 : ¬ ¬ w.rational
  /-- [s10] 원문: "특수관계인인 대신증권 주식회사" -/
  a2 : Related w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6558
    decreeBefore := some 17457
    form := .transfer
    tiesFromTaxpayer := [.officerOrEmployee]
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl⟩, ⟨?_, Or.inl ⟨.officerOrEmployee, ?_, trivial⟩⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2005Du10545
