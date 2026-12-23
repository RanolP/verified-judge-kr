import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2018-07-20 선고 2015두39842 (경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-07-20_2015두39842.md` (sha256 `ecac49a4b784bb58…`).
문장 대장: `docs/cit52/ledger/2015두39842.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2015Du39842

namespace I1

/-!
## 쟁점 2015두39842-1 — 검증용(사후 검증)

법원의 결론: 부인하지 않는다
[s50] 원문: "원고가 후순위차입금 이자율을 연 16%로 정한 것이 건전한 사회통념이나 상관행에 비추어 경제적 합리성이 없는 비정상적인 것이라고 보기 어렵다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2011. 12. 31. 법률 제11128호로 개정되기 전의 것) 제52조" -/
  f1 : w.lawBefore = some 11128
  /-- [m1] 원문: "구 법인세법 시행령(2016. 2. 12. 대통령령 제26981호로 개정되기 전의 것) 제88조 제1항" -/
  f2 : w.decreeBefore = some 26981
  /-- [s21] 원문: "위 주주들로부터 후순위로 차입하는 후순위대출약정을 체결하였고" -/
  f3 : w.form = .borrowing
  /-- [s22] 원문: "그 다음 날부터 2012년 말까지는 연 16%" -/
  f4 : w.price = 1600

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s50] 원문: "경제적 합리성이 없는 비정상적인 것이라고 보기 어렵다" -/
  a1 : ¬ ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Denied w := by
  intro d
  exact ha.a1 d.2.2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 11128
    decreeBefore := some 26981
    form := .borrowing
    price := 1600
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2015Du39842
