import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2018-07-20 선고 2015두45298 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-07-20_2015두45298.md` (sha256 `d42bd9197f80c3b9…`).
문장 대장: `docs/cit52/ledger/2015두45298.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2015Du45298

namespace I1

/-!
## 쟁점 2015두45298-1 — 검증용(사후 검증)

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s19] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이 부당행위계산부인 등에 관한 법리오해, 심리미진, 이유모순 또는 논리와 경험의 법칙에 반하여 자유심증주의의 한계를 벗어나는 등의 위법이 없다"

**미증명** (circular): 다툰 점은 후순위차입금 이자율을 연 13.9%로 정한 것이 경제적 합리성을 결했는지 하나인데, 그 답을 법원의 판단 그대로 전제로 받고 있었다. 거기서 결론까지는 부인의 요건(¬ rational) 하나를 부정하는 것뿐이고 인정사실은 하나도 결론에 쓰이지 않는다. 법원이 든 사정은 여러 사정을 종합한 것이어서 조문이나 다른 판결의 규칙으로 합리성을 끌어낼 수 없다. 과세관청이 든 시가를 배척한 둘째 이유는 시가가 얼마인지 말하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "구 법인세법(2010. 12. 30. 법률 제10423호로 개정되기 전의 것) 제52조" -/
  f1 : w.lawBefore = some 10423
  /-- [s12] 원문: "구 법인세법 시행령(2011. 6. 3. 대통령령 제22951호로 개정되기 전의 것) 제88조 제1항 제7호" -/
  f2 : w.decreeBefore = some 22951
  /-- [s11] 원문: "원고가 2004. 1. 15. 당시 주주 등으로부터 2,144억 원을 후순위로 차입하면서" -/
  f3 : w.form = .borrowing
  /-- [s11] 원문: "원고가 2004. 1. 15. 당시 주주 등으로부터 2,144억 원을 후순위로 차입하면서" -/
  f4 : w.loanDate = 20040115
  /-- [s11] 원문: "그 이자율을 연 13.9%로 정한 것" -/
  f5 : w.price = 1390

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "건전한 사회통념이나 상관행에 비추어 경제적 합리성이 없는 비정상적인 것이라고 볼 수 없다고 판단하였다" -/
  a1 : ¬ ¬ w.rational

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10423
    decreeBefore := some 22951
    form := .borrowing
    loanDate := 20040115
    price := 1390
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2015Du45298
