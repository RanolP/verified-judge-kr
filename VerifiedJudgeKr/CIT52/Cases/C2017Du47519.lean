import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2018-12-28 선고 2017두47519 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-12-28_2017두47519.md` (sha256 `4d1795c9a7b9b96d…`).
원심: 부산고등법원 2017-05-19 선고 2016누22544, precedent-kr `세무/하급심/부산고등법원_2017-05-19_2016누22544.md` (sha256 `8675e7f34d601ca7…`).
문장 대장: `docs/cit52/ledger/2017두47519.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2017Du47519

namespace I1

/-!
## 쟁점 2017두47519-1 — 검증용(사후 검증)

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s43] 원문: "경제적 합리성이 없는 비정상적인 거래행위로서 부당행위계산부인의 대상에 해당한다고 보기 어렵다"

**미증명** (circular): 다툰 점은 주식을 60억 원에 양도한 것이 경제적 합리성을 결했는지 하나인데, 그 답을 법원의 판단 그대로 전제로 받고 있었다. 거기서 결론까지는 부인의 요건(¬ rational) 하나를 부정하는 것뿐이고 인정사실은 하나도 결론에 쓰이지 않는다. 법원이 든 사정은 여러 사정을 종합한 것이어서 조문이나 다른 판결의 규칙으로 합리성을 끌어낼 수 없다. 법원은 거래가격만으로 저가양도인지 볼 것이 아니라고 했을 뿐(s48) 시가를 정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2010. 12. 30. 법률 제10423호로 개정되기 전의 것) 제52조" -/
  f1 : w.lawBefore = some 10423
  /-- [m1] 원문: "구 법인세법 시행령(2010. 2. 18. 대통령령 제22035호로 개정되기 전의 것) 제88조 제1항" -/
  f2 : w.decreeBefore = some 22035
  /-- [s27] 원문: "원고는 2009. 7. 24. 에듀아크와 사이에 에듀아크가 보유하고 있는 우석에스티에스의 기명식 보통주식 7,030,000주" -/
  f3 : w.actDate = 20090724
  /-- [s27] 원문: "에듀아크가 보유하고 있는 우석에스티에스의 기명식 보통주식 7,030,000주(총발행주식의 99.43%이다. 이하 ‘이 사건 주식’이라고 한다)를 대금 60억 원(1주당 인수가격 853.485원)에 양수" -/
  f4 : w.form = .transfer
  /-- [s27] 원문: "대금 60억 원" -/
  f5 : w.price = 6000000000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s48] 원문: "이 사건 거래가 비정상적인 것으로서 경제적 합리성이 없다고 단정할 수 없다" -/
  a1 : ¬ ¬ w.rational

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10423
    decreeBefore := some 22035
    actDate := 20090724
    form := .transfer
    price := 6000000000
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2017Du47519
