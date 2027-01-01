import VerifiedJudgeKr.CIT52.Rules

/-!
# 서울행정법원 2011-04-01 선고 2010구합26056 (법인세등부과처분취소)

원문: precedent-kr `세무/하급심/서울행정법원_2011-04-01_2010구합26056.md` (sha256 `fd1e6e999dc7427f…`).
문장 대장: `docs/cit52/ledger/2010구합26056.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2010GuHap26056

namespace I1

/-!
## 쟁점 2010구합26056-1 — hold-out(사후 검증)

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s61] 원문: "구 법인세법 제52조 소정의 요건을 갖추지 못하였으므로 위법하다"

**미증명** (circular): 다툰 점은 합병을 전후한 대손충당금 설정이 경제적 합리성을 결했는지 하나인데, 그 답을 법원의 판단 그대로 전제로 받고 있었다. 거기서 결론까지는 부인의 요건(¬ rational) 하나를 부정하는 것뿐이고 인정사실은 하나도 쓰지 않는다. 법원이 든 사정은 "제반 사정을 종합"한 것이어서 조문이나 다른 판결의 규칙으로 합리성을 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2008. 12. 26. 법률 제9267호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 9267
  /-- [m7] 원문: "구 법인세법 시행령(2003. 12. 30. 대통령령 제18174호로 개정되기 전의 것)" -/
  f2 : w.decreeBefore = some 18174
  /-- [s9] 원문: "2003. 9. 30. 원고가 74%의 지분을 보유하고 있던 국민신용카드 주식회사(이하 ‘국민카드’라 한다)를 흡수합병" -/
  f3 : w.actDate = 20030930
  /-- [s9] 원문: "원고가 74%의 지분을 보유하고 있던 국민신용카드 주식회사" -/
  f4 : ∃ r d, Tie.investee r 740 d ∈ w.tiesFromTaxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s56] 원문: "이는 경제적 합리성을 결한 것으로 인정되지 않는다" -/
  a1 : w.rational

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9267
    decreeBefore := some 18174
    actDate := 20030930
    tiesFromTaxpayer := [.investee none 740]
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, ⟨none, false, by simp [model, World.base]⟩⟩, ⟨by simp [model, World.base]⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2010GuHap26056
