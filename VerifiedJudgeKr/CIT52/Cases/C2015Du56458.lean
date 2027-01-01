import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2018-08-30 선고 2015두56458 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-08-30_2015두56458.md` (sha256 `3269317b37216a84…`).
문장 대장: `docs/cit52/ledger/2015두56458.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2015Du56458

namespace I1

/-!
## 쟁점 2015두56458-1 — 검증용(사후 검증)

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s11] 원문: "이 사건 처분은 위법하다고 판단하였다"

**미증명** (circular): 다툰 점은 후순위차입금 이자율을 연 20%로 정한 것이 경제적 합리성을 결했는지 하나인데, 그 답을 법원의 판단 그대로 전제로 받고 있었다. 거기서 결론까지는 부인의 요건(¬ rational) 하나를 부정하는 것뿐이고 인정사실은 하나도 결론에 쓰이지 않는다. 법원이 든 사정은 여러 사정을 종합한 것이어서 조문이나 다른 판결의 규칙으로 합리성을 끌어낼 수 없다. 원심이 감정에 따른 시가를 연 19.63%로 보았으므로(s12) 차액이 시가의 5%에 못 미친다는 길(제88조 제3항)을 생각할 수 있으나, 법원이 그 이유를 들지 않았고 차입일도 판결문에 없어 세우지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "구 법인세법(2010. 12. 30. 법률 제10423호로 개정되기 전의 것) 제52조" -/
  f1 : w.lawBefore = some 10423
  /-- [s11] 원문: "구 법인세법 시행령(2011. 6. 3. 대통령령 제22951호로 개정되기 전의 것) 제88조 제1항 제7호" -/
  f2 : w.decreeBefore = some 22951
  /-- [s11] 원문: "원고가 주주들로부터 266억 원을 후순위로 차입하면서" -/
  f3 : w.form = .borrowing
  /-- [s11] 원문: "그 이자율을 연 20%로 정한 것" -/
  f4 : w.price = 2000
  /-- [s11] 원문: "원고가 주주들로부터 266억 원을 후순위로 차입하면서" -/
  f5 : ∃ h, Tie.shareholder h ∈ w.tiesFromTaxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "건전한 사회통념이나 상관행에 비추어 경제적 합리성이 없는 비정상적인 것이라고 볼 수 없으므로" -/
  a1 : ¬ ¬ w.rational

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10423
    decreeBefore := some 22951
    form := .borrowing
    price := 2000
    tiesFromTaxpayer := [.shareholder {}]
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2015Du56458
