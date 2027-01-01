import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 1995-02-10 선고 94누1913 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-02-10_94누1913.md` (sha256 `18ffed26cccef376…`).
문장 대장: `docs/cit52/ledger/94누1913.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C94Nu1913

namespace I1

/-!
## 쟁점 94누1913-1 — hold-out(사후 검증)

법원의 결론: 부당행위계산으로 부인한다
[s15] 원문: "같은법시행령 제47조 제1항 소정의 부인대상이 되는 법인의 행위에 해당한다고 할 것이다"

**미증명** (no_facts): 경제적 합리성의 결여(¬ w.rational)를 말하는 구절이 없다. 법원은 임대차갱신계약서와 차용증이 조세 부담을 회피하기 위한 허위·가장행위라고 했으나 이는 실질 거래를 확정하는 판단이고, 무상 대여 자체가 경제적 합리성이 없다는 판단은 적지 않았다. 당좌대월이자율 등 시가 이자율의 수치도 없어 Below w는 '무상으로 대여'라는 판단 구절로 받았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s11] 원문: "구 법인세법시행령 제47조 제1항(1991.12.31. 대통령령 제13195호로 개정되기 전의 것" -/
  f2 : w.decreeBefore = some 13195
  /-- [s15] 원문: "위 소외 2 개인이 그 중 금 250,000,000원을 원고로부터 무상으로 대여받아" -/
  f3 : w.form = .lending
  /-- [s15] 원문: "원고로부터 무상으로 대여받아" -/
  f4 : w.price = 0
  /-- [s14] 원문: "원고의 대표이사인 위 소외 2" -/
  f5 : w.tiesFromTaxpayer = [.officerOrEmployee]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "내국법인인 원고가 대통령령이 정하는 특수관계자인 위 소외 2에게 무상으로 금 250,000,000원을 대여한 것인 이상" -/
  a1 : Below w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Related w ∧ TypeMet w := by
  refine ⟨Or.inl ⟨.officerOrEmployee, by simp [hf.f5], by simp [TieQualifies]⟩, ?_⟩
  simp only [TypeMet, hf.f3]
  exact Or.inr (Or.inl hf.f4)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 13195
    form := .lending
    price := 0
    overdraftRate := 1
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl⟩, ⟨⟨1, .rate 1 (Or.inl rfl) (.overdraft (Or.inl (by simp [decreeLacks, model])) (Or.inl (by simp [decreeLacks, model])) (Or.inl (by simp [decreeLacks, model])) (Or.inl rfl)), by decide, Or.inl (Or.inl (by simp [decreeLacks, model]))⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C94Nu1913
