import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2013-07-11 선고 2011두12726 (등록세등 부과처분 취소)

원문: precedent-kr `세무/대법원/대법원_2013-07-11_2011두12726.md` (sha256 `68ee25d74d3215c5…`).
원심: 서울고등법원 2011-04-28 선고 2010누35885, precedent-kr `세무/하급심/서울고등법원_2011-04-28_2010누35885.md` (sha256 `82336f841eb03c7b…`).
문장 대장: `docs/metro13/ledger/2011두12726.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C2011Du12726

namespace I1

/-!
## 쟁점 2011두12726-1 — 보정용

법원의 결론: 중과하지 않는다
[s10] 원문: "이 사건 부동산등기에 대하여도 시행령 제102조 제7항이 적용된다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: merger_branch
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2010. 1. 1. 법률 제9924호로 개정되기 전의 것) 제138조 제1항 제3호" -/
  f1 : w.lawBefore = some 9924
  /-- [m1] 원문: "구 지방세법 시행령(2009. 5. 21. 대통령령 제21498호로 개정되기 전의 것) 제102조 제7항" -/
  f2 : w.decreeBefore = some 21498
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s10] 원문: "주식회사 코오롱스포렉스의 종전 본점 소재지에 원고의 지점을 설치한 다음" -/
  f4 : w.eventKind = .branch
  /-- [원심 서울고등법원 2011-04-28 선고 2010누35885 · a15] 원문: "2009. 3. 24. 원고 앞으로 소유권이전등기를 마쳤다"
  상급심에서 파기·배척되지 않음: 처분의 경위·인정사실(다툼 없는 사실)이고 상고심에서 다투어지지 않았다. -/
  f5 : w.tax = .registration ∧ w.regDate = some 20090324
  /-- [원심 서울고등법원 2011-04-28 선고 2010누35885 · a16] 원문: "구 지방세법 시행령(2009. 5. 21. 대통령령 제21498호로 개정되기 전의 것, 이하 ‘시행령’이라 한다) 제102조 제2항에 의한 중과세율을 적용하여야 한다는 피고의 의견에 따라"
  상급심에서 파기·배척되지 않음: 처분의 경위·인정사실(다툼 없는 사실)이고 상고심에서 다투어지지 않았다. -/
  f6 : w.basis = .metroCorp
  /-- [원심 서울고등법원 2011-04-28 선고 2010누35885 · a11] 원문: "원고는 1987. 3. 25. 과천시 (이하 생략)을 본점소재지로 하여 설립된 법인으로 주식회사 코오롱스포렉스(이하 ‘코오롱스포렉스’라 한다)를 흡수합병하여 2005. 6. 8. 합병등기를 마쳤다"
  상급심에서 파기·배척되지 않음: 처분의 경위·인정사실(다툼 없는 사실)이고 상고심에서 다투어지지 않았다. -/
  f7 : w.mergerDate = some 20050608 ∧ w.ownIncDate = some 19870325
  /-- [원심 서울고등법원 2011-04-28 선고 2010누35885 · a12] 원문: "코오롱스포렉스(당시 상호는 삼경동화레자 주식회사였다)는 1972. 12. 21. 설립되었는데"
  상급심에서 파기·배척되지 않음: 처분의 경위·인정사실(다툼 없는 사실)이고 상고심에서 다투어지지 않았다. -/
  f8 : w.otherIncDate = some 19721221

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "기존법인인 원고가 역시 기존법인인 주식회사 코오롱스포렉스를 흡수합병하여" -/
  a1 : BothOld w
  /-- [s10] 원문: "흡수합병하여 주식회사 코오롱스포렉스의 종전 본점 소재지에 원고의 지점을 설치한 다음 그때부터 5년 이내에 위 지점의 영업에 사용되던 부동산을 취득하여 마친 이 사건 부동산등기" -/
  a2 : w.fromMerger
  /-- [s10] 원문: "그때부터 5년 이내에 위 지점의 영업에 사용되던 부동산을 취득하여" -/
  a3 : Within5y w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excepted w := by
  exact Or.inr ⟨hf.f6, Or.inr (Or.inr (Or.inl
    ⟨Or.inr ⟨by simp [decreeHas, hf.f2], Or.inl ⟨20090324, by simp [taxDate, hf.f5.1, hf.f5.2], by decide⟩⟩, ha.a1, ha.a2⟩))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9924
    decreeBefore := some 21498
    eventKind := .branch
    eventDate := some 20050601
    acqDate := some 20090324
    regDate := some 20090324
    mergerDate := some 20050608
    ownIncDate := some 19870325
    otherIncDate := some 19721221
    fromMerger := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨by constructor <;> simp [model, World.base], ⟨⟨20050608, 19870325, 19721221, rfl, rfl, rfl, by decide, by decide⟩, by simp [model, World.base], ⟨20050601, 20090324, rfl, rfl, by decide, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C2011Du12726
