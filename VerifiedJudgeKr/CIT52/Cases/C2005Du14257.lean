import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2007-12-13 선고 2005두14257 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-12-13_2005두14257.md` (sha256 `d602118321baa0a8…`).
문장 대장: `docs/cit52/ledger/2005두14257.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2005Du14257

namespace I3

/-!
## 쟁점 2005두14257-3 — 보정용

법원의 결론: 부인하지 않는다
[s20] 원문: "원고 아틀라스인베스트먼트의 위 양도행위가 경제적 합리성을 무시한 부당행위계산에 해당한다고 할 수 없다고 판단한 것은 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m1] 원문: "법인세법 제52조, 구 법인세법 시행령(2001. 12. 31. 대통령령 제17457호로 개정되기 전의 것) 제88조 제1항" -/
  f2 : w.decreeBefore = some 17457
  /-- [s20] 원문: "기존 주식지분비율대로 주식양도가 이루어졌으며" -/
  f3 : w.form = .transfer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "경제적 합리성을 무시한 부당행위계산에 해당한다고 할 수 없다" -/
  a1 : w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Denied w := by
  have _hform := hf.f3
  exact not_denied_of_rational w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 17457
    form := .transfer
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl⟩, ⟨?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT52.Cases.C2005Du14257
