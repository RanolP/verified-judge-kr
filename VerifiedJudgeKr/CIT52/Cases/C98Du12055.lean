import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2000-11-10 선고 98두12055 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-11-10_98두12055.md` (sha256 `39fdb21bf4a51ceb…`).
문장 대장: `docs/cit52/ledger/98두12055.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C98Du12055

namespace I1

/-!
## 쟁점 98두12055-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s11] 원문: "원고의 이 사건 골프회원권의 매입은 부당행위계산부인의 대상인 무수익자산의 매입에 해당한다 할 것이고"

**미증명** (no_facts): 판결문에 경제적 합리성의 결여(¬ rational)를 말하는 구절이 없다. 법원은 무수익자산 매입에 해당한다는 판단에서 곧바로 부당행위계산이라고 했다. 특수관계인과의 거래와 유형 해당(무수익자산 매입)만 부분 증명했다. 특수관계도 원자 사실(출자관계 등)이 없어 원심 인정 구절('특수관계에 있는')을 전제로 받았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [s9] 원문: "구 법인세법시행령(1998. 12. 31. 대통령령 제15970호로 개정되기 전의 것, 이하 같다) 제46조 제2항 제3호" -/
  f2 : w.decreeBefore = some 15970
  /-- [s8] 원문: "1992. 7. 4. 위 골프회원권 각 100구좌씩 도합 200구좌를 매입한 사실" -/
  f3 : w.form = .purchase
  /-- [s8] 원문: "1992. 7. 4. 위 골프회원권 각 100구좌씩 도합 200구좌를 매입한 사실" -/
  f4 : w.actDate = 19920704

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "특수관계에 있는 원고 및 소외 주식회사 금강이" -/
  a1 : Related w
  /-- [s9] 원문: "이 사건 골프회원권은 무수익자산에 해당하고" -/
  a2 : w.noYield

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Related w ∧ TypeMet w := by
  refine ⟨ha.a1, ?_⟩
  simp only [TypeMet, hf.f3]
  exact Or.inr (Or.inl ha.a2)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .purchase
    actDate := 19920704
    tiesFromTaxpayer := [.officerOrEmployee]
    noYield := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩, ?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C98Du12055
