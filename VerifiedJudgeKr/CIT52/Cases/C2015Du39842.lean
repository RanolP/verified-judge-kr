import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2018-07-20 선고 2015두39842 (경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-07-20_2015두39842.md` (sha256 `ecac49a4b784bb58…`).
원심: 대전고등법원 2015-01-29 선고 2014누10668, precedent-kr `세무/하급심/대전고등법원_2015-01-29_2014누10668.md` (sha256 `aa269ef5d0107bd0…`).
제1심: 대전지방법원 2014-05-21 선고 2013구합100339, precedent-kr `세무/하급심/대전지방법원_2014-05-21_2013구합100339.md` (sha256 `a5cd967cb2e9f470…`).
문장 대장: `docs/cit52/ledger/2015두39842.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2015Du39842

namespace I1

/-!
## 쟁점 2015두39842-1 — 검증용(사후 검증)

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s50] 원문: "원고가 후순위차입금 이자율을 연 16%로 정한 것이 건전한 사회통념이나 상관행에 비추어 경제적 합리성이 없는 비정상적인 것이라고 보기 어렵다"

**미증명** (circular): 다툰 점은 후순위차입금 이자율을 연 16%로 정한 것이 경제적 합리성을 결했는지 하나인데, 그 답을 법원의 판단 그대로 전제로 받고 있었다. 거기서 결론까지는 부인의 요건(¬ rational) 하나를 부정하는 것뿐이고 인정사실은 하나도 결론에 쓰이지 않는다. 법원이 든 사정은 여러 사정을 종합한 것이어서 조문이나 다른 판결의 규칙으로 합리성을 끌어낼 수 없다. 과세관청이 주장한 연 13.41%가 시가라고 단정하기 어렵다는 둘째 이유는 시가가 얼마인지 말하지 않아 고율 차용이 아니라는 것(¬ Above)까지 가지 못한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2011. 12. 31. 법률 제11128호로 개정되기 전의 것) 제52조" -/
  f1 : w.lawBefore = some 11128
  /-- [m1] 원문: "구 법인세법 시행령(2016. 2. 12. 대통령령 제26981호로 개정되기 전의 것) 제88조 제1항" -/
  f2 : w.decreeBefore = some 26981
  /-- [s21] 원문: "위 주주들로부터 후순위로 차입하는 후순위대출약정을 체결하였고" -/
  f3 : w.form = .borrowing
  /-- [s22] 원문: "그 다음 날부터 2012년 말까지는 연 16%" -/
  f4 : w.price = 1600
  /-- [원심 대전고등법원 2015-01-29 선고 2014누10668 · a17] 원문: "같은 날 주주이던 소외 1 회사로부터 1,822.5억 원을"
  상급심이 수긍함: [s21] "위 주주들로부터 후순위로 차입하는 후순위대출약정을 체결하였고" -/
  f5 : ∃ h : Holding, Tie.shareholder h ∈ w.tiesFromTaxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s50] 원문: "경제적 합리성이 없는 비정상적인 것이라고 보기 어렵다" -/
  a1 : ¬ ¬ w.rational

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 11128
    decreeBefore := some 26981
    form := .borrowing
    price := 1600
    tiesFromTaxpayer := [.shareholder {}]
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, ⟨{}, by simp [model]⟩⟩, ⟨?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2015Du39842
