import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2007-12-13 선고 2005두14257 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-12-13_2005두14257.md` (sha256 `d602118321baa0a8…`).
원심: 서울고등법원 2005-10-12 선고 2004누4583, precedent-kr `세무/하급심/서울고등법원_2005-10-12_2004누4583.md` (sha256 `a5d89989e700dfc7…`).
문장 대장: `docs/cit52/ledger/2005두14257.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2005Du14257

namespace I3

/-!
## 쟁점 2005두14257-3 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s20] 원문: "원고 아틀라스인베스트먼트의 위 양도행위가 경제적 합리성을 무시한 부당행위계산에 해당한다고 할 수 없다고 판단한 것은 정당하다"

**미증명** (circular): 다툰 점은 주식을 기존 지분비율대로 양도한 것이 경제적 합리성을 결했는지 하나인데, 그 답을 법원의 판단 그대로 전제로 받고 있었다. 거기서 결론까지는 부인의 요건(¬ rational) 하나를 부정하는 것뿐이고 인정사실은 하나도 쓰지 않는다. 법원이 든 사정은 "제반 사정을 종합"한 것이어서 조문이나 다른 판결의 규칙으로 합리성을 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m1] 원문: "법인세법 제52조, 구 법인세법 시행령(2001. 12. 31. 대통령령 제17457호로 개정되기 전의 것) 제88조 제1항" -/
  f2 : w.decreeBefore = some 17457
  /-- [s20] 원문: "기존 주식지분비율대로 주식양도가 이루어졌으며" -/
  f3 : w.form = .transfer
  /-- [원심 서울고등법원 2005-10-12 선고 2004누4583 · a109] 원문: "1주당 29,938원에 각 양도하였는데"
  상급심이 수긍함: [s20] "원심이 그 판시와 같은 사실을 인정한 다음" -/
  f4 : w.price = 29938
  /-- [원심 서울고등법원 2005-10-12 선고 2004누4583 · a105] 원문: "원고 아틀라스인베스트먼트는 2000. 2. 18."
  상급심이 수긍함: [s20] "원심이 그 판시와 같은 사실을 인정한 다음" -/
  f5 : w.actDate = 20000218
  /-- [원심 서울고등법원 2005-10-12 선고 2004누4583 · a105] 원문: "위 원고의 대표이사인"
  상급심이 수긍함: [s20] "원심이 그 판시와 같은 사실을 인정한 다음" -/
  f6 : Tie.officerOrEmployee ∈ w.tiesFromTaxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "경제적 합리성을 무시한 부당행위계산에 해당한다고 할 수 없다" -/
  a1 : w.rational

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 17457
    form := .transfer
    price := 29938
    actDate := 20000218
    tiesFromTaxpayer := [.officerOrEmployee]
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, by simp [model, World.base]⟩, ⟨?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT52.Cases.C2005Du14257
