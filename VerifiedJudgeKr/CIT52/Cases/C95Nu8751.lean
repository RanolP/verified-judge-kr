import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 1996-07-26 선고 95누8751 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-07-26_95누8751.md` (sha256 `b5a0e82bbab97e8b…`).
문장 대장: `docs/cit52/ledger/95누8751.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C95Nu8751

namespace I1

/-!
## 쟁점 95누8751-1 — hold-out(사후 검증)

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s26] 원문: "부당행위계산 부인대상에 해당하지 아니한다고 판단한 원심의 결론은 앞에 설시한 법리에 비추어 정당하다"

**미증명** (circular): 다툰 점은 토지를 감정가액보다 낮게 평가해 현물출자한 것이 경제적 합리성을 결했는지 하나인데, 그 답을 법원의 판단 그대로 전제로 받고 있었다. 거기서 결론까지는 부인의 요건(¬ rational) 하나를 부정하는 것뿐이고 인정사실은 하나도 결론에 쓰이지 않는다. 법원이 든 사정은 여러 사정을 종합한 것이어서 조문이나 다른 판결의 규칙으로 합리성을 끌어낼 수 없다. 법원은 감정가액을 시가로 보면 계산상으로는 저가양도일 수 있다고 했으므로(s23) 유형을 부정하는 길도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "당시 감정가액이 금 841,500,000원인 이 사건 토지를 현물출자하고" -/
  f1 : w.form = .transfer
  /-- [s19] 원문: "그 후 1988. 12. 28. 소외 회사는 자본금 700,000,000원을 증자하면서" -/
  f2 : w.actDate = 19881228
  /-- [s31] 원문: "원고가 이 사건 토지를 금 700,000,000원으로 평가하여 현물출자한 사실" -/
  f3 : w.price = 700000000
  /-- [s19] 원문: "당시 감정가액이 금 841,500,000원인 이 사건 토지" -/
  f4 : w.appraisals = [841500000]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "위 현물출자가 건전한 사회통념이나 상관행에 어긋나는 비정상적인 거래로 경제적 합리성이 결여된 것이라고 보기 어렵고" -/
  a1 : ¬ ¬ w.rational

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .transfer
    actDate := 19881228
    price := 700000000
    appraisals := [841500000]
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C95Nu8751
