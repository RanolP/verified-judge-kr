import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 1997-05-28 선고 95누18697 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-05-28_95누18697.md` (sha256 `480191a12606aa67…`).
문장 대장: `docs/cit52/ledger/95누18697.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C95Nu18697

namespace I1

/-!
## 쟁점 95누18697-1 — hold-out(사후 검증)

법원의 결론: 부당행위계산으로 부인한다
[s13] 원문: "원심의 위와 같은 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m1] 원문: "구 법인세법시행령(1993. 12. 31. 대통령령 제14080호로 개정되기 전의 것) 제46조 제2항 제9호" -/
  f2 : w.decreeBefore = some 14080
  /-- [s12] 원문: "영업권 이전에 대한 대가로 소외 1 등에게는 주식발행초과금의 납입을 면하게 하고 펩시사만이 이를 납입하게 함" -/
  f3 : w.form = .other
  /-- [s12] 원문: "원고 회사의 주식 전부를 소유한 주주이자 이사들인 소외 1 및 그 처인 소외 2, 형인 소외 3" -/
  f4 : Tie.officerOrEmployee ∈ w.tiesFromTaxpayer
  /-- [s12] 원문: "1991. 6. 12. 합작법인인 소외 회사를 설립하였으며(주식보유비율은 소외 1 등이 50.9%" -/
  f5 : Tie.investee (some 509) ∈ w.tiesFromTaxpayer
  /-- [s12] 원문: "1991. 10. 1. 소외 한국피자헛 주식회사(이하 소외 회사라고 한다)에 영업권의 대가는 따로 지급받지 아니한 채 직영점포 19개의 임차보증금 및 시설물 일체를 대금 6,782,205,922원에 양도" -/
  f6 : w.actDate = 19911001

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "위 거래행위가 위 시행령 제46조 제2항 제9호에 정한 이익분여에 해당하는 이상" -/
  a1 : w.benefitConferred
  /-- [s12] 원문: "정상적 경제인의 합리적 거래형식이 아닌 우회적인 행위형식" -/
  a2 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  refine ⟨Or.inl ⟨.officerOrEmployee, hf.f4, by simp [TieQualifies]⟩, ?_, ha.a2⟩
  simp only [TypeMet, hf.f3]
  exact Or.inl ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 14080
    form := .other
    tiesFromTaxpayer := [.officerOrEmployee, .investee (some 509)]
    actDate := 19911001
    benefitConferred := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, by simp [model], by simp [model], rfl⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C95Nu18697
