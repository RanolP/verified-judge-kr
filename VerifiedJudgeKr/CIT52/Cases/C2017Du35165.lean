import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2020-12-10 선고 2017두35165 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2020-12-10_2017두35165.md` (sha256 `25a885b66269504f…`).
문장 대장: `docs/cit52/ledger/2017두35165.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2017Du35165

namespace I1

/-!
## 쟁점 2017두35165-1 — 검증용(사후 검증)

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s33] 원문: "부당행위계산 부인의 대상에 해당한다고 보기 어렵다"

**미증명** (circular): 다툰 점은 대표이사 대신 풋옵션의 상대방이 되어 주식을 매수한 것이 경제적 합리성을 결했는지 하나인데, 그 답을 법원의 판단 그대로 전제로 받고 있었다. 거기서 결론까지는 부인의 요건(¬ rational) 하나를 부정하는 것뿐이고 인정사실은 하나도 결론에 쓰이지 않는다. 법원이 든 사정은 여러 사정을 종합한 것이어서 조문이나 다른 판결의 규칙으로 합리성을 끌어낼 수 없다. 법원은 시가보다 높게 샀다고 하더라도 합리성이 없다고 할 수 없다고 했을 뿐(s33, s38) 시가를 정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2010. 12. 30. 법률 제10423호로 개정되기 전의 것) 제52조" -/
  f1 : w.lawBefore = some 10423
  /-- [m1] 원문: "구 법인세법 시행령(2011. 6. 3. 대통령령 제22951호로 개정되기 전의 것) 제88조 제1항" -/
  f2 : w.decreeBefore = some 22951
  /-- [s22] 원문: "신한캐피탈로부터 이 사건 주식을 이 사건 풋옵션계약에서 미리 정한 매매가격 산정방식에 따라 1주당 23,518원 합계 4,703,600,000원에 매수하였다" -/
  f3 : w.form = .purchase
  /-- [s22] 원문: "원고는 2010. 11. 23. 신한캐피탈로부터 이 사건 주식을" -/
  f4 : w.actDate = 20101123
  /-- [s22] 원문: "1주당 23,518원" -/
  f5 : w.price = 23518
  /-- [s16] 원문: "이 사건 회사의 주식 20만 주(이하 ‘이 사건 주식’이라고 한다)" -/
  f6 : w.qty = 200000
  /-- [s14] 원문: "설립된 비상장법인" -/
  f7 : w.asset = .unlistedShare

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s38] 원문: "이 사건 거래가 비정상적인 것으로서 경제적 합리성이 없다고 단정할 수 없다" -/
  a1 : ¬ ¬ w.rational

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10423
    decreeBefore := some 22951
    form := .purchase
    actDate := 20101123
    price := 23518
    qty := 200000
    asset := .unlistedShare
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2017Du35165
