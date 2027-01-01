import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2013-11-28 선고 2013두12645 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-11-28_2013두12645.md` (sha256 `e544d2191b5e7a8b…`).
원심: 서울고등법원 2013-06-05 선고 2012누31054, precedent-kr `세무/하급심/서울고등법원_2013-06-05_2012누31054.md` (sha256 `b17c9d9e2c24ac12…`).
제1심: 서울행정법원 2012-09-07 선고 2012구합5107, precedent-kr `세무/하급심/서울행정법원_2012-09-07_2012구합5107.md` (sha256 `3483876a7748e4d3…`).
문장 대장: `docs/cit52/ledger/2013두12645.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2013Du12645

namespace I2

/-!
## 쟁점 2013두12645-2 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s22] 원문: "이 사건 대여거래에 대하여는 법인세법 제52조 소정의 부당행위계산부인이나 법인세법 제28조 제1항 제4호 (나)목 소정의 업무무관 가지급금의 손금불산입 관련 규정을 적용할 수 없다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: own_purpose
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2010. 12. 30. 법률 제10423호로 개정되기 전의 것) 제3조 제1항, 제3항, 제28조 제1항 제4호 (나)목, 제29조 제1항, 제52조" -/
  f1 : w.lawBefore = some 10423
  /-- [m1] 원문: "구 법인세법 시행령(2009. 2. 4. 대통령령 제21302호로 개정되기 전의 것) 제53조 제1항, 제56조 제5항, 제61조 제2항 제7호, 제88조 제1항 제6호" -/
  f2 : w.decreeBefore = some 21302
  /-- [s20] 원문: "원고는 수산업협동조합법에 의하여 지구별 수산업협동조합 등의 조합원이 출자하여 설립한 비영리내국법인" -/
  f3 : w.nonprofit = true
  /-- [s20] 원문: "현금자동인출기 코너 설치비 37억 원을 무이자로 대여하였고" -/
  f4 : w.form = .lending
  /-- [s20] 원문: "무이자로 대여하였고" -/
  f5 : w.price = 0
  /-- [s20] 원문: "지구별 수산업협동조합 등의 조합원이 출자하여 설립한 비영리내국법인으로서, 2004 내지 2008 사업연도에 소속 조합원인 강진군수산업협동조합 등 44개 조합에" -/
  f6 : ∃ h, Tie.shareholder h ∈ w.tiesFromTaxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "이 사건 대여거래는 원고가 고유목적사업에 사용하기 위하여 수익사업에 속하는 차입금을 무상으로 대여한 경우에 해당한다" -/
  a1 : w.ownPurpose

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excepted w := by
  exact Or.inr (Or.inr (Or.inr (Or.inl ⟨hf.f3, ha.a1⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10423
    decreeBefore := some 21302
    nonprofit := true
    form := .lending
    price := 0
    tiesFromTaxpayer := [.shareholder {}]
    ownPurpose := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, ⟨{}, by simp [model]⟩⟩, ⟨?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2013Du12645
