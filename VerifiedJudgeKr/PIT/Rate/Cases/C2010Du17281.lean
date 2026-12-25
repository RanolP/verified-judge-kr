import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2012-10-25 선고 2010두17281 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-10-25_2010두17281.md` (sha256 `34e3cc3cc5a656a8…`).
원심: 부산고등법원 2010-07-14 선고 2010누1873, precedent-kr `세무/하급심/부산고등법원_2010-07-14_2010누1873.md` (sha256 `acca498e87136c37…`).
문장 대장: `docs/pit104/ledger/2010두17281.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C2010Du17281

namespace I1

/-!
## 쟁점 2010두17281-1 — 보정용

법원의 결론: 처분이 적용한 세율 구분의 요건을 갖췄다(적법)
[s34] 원문: "이 사건 토지가 비사업용 토지에서 제외될 수 없다고 판단한 것은 위의 법리에 따른 것으로서"

**미증명** (rule_gap): 하급심에서 양도일(2007. 12. 27.)을 채웠다. 남은 것은 법 제104조의3 제1항 제1호 (나)목(도시지역 안의 농지) 본문·단서(시행령 제168조의8 제5항·제6항의 편입 전 1년 재촌·자경)와 제168조의6 기간기준의 규칙이다. 원심의 비사업용 토지 판단(a50)은 다툼이 된 단서 배제를 품고 있어 itemPeriod로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "이 사건 부칙조항에 따라 이 사건 가중세율조항을 적용하여 이 사건 처분의 위법 여부를 판단한 것" -/
  f1 : w.applied = .nonBusinessLand
  /-- [s16] 원문: "이 사건 토지를 보유하다가 제3자에게 양도한 이 사건" -/
  f2 : w.asset = .realEstate
  /-- [s34] 원문: "원고들이 이 사건 토지를 2005. 12. 6. 취득한 때부터" -/
  f3 : w.acqDate = some 20051206
  /-- [원심 부산고등법원 2010-07-14 선고 2010누1873 · a12] 원문: "2007. 12. 27. 글로리에너지 주식회사에"
  상급심에서 파기·배척되지 않음: 대법원이 다투지 않고 전제한 원심·제1심의 처분 경위·인정사실이다. -/
  f4 : w.transferDate = some 20071227

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    applied := .nonBusinessLand
    asset := .realEstate
    acqDate := some 20051206
    transferDate := some 20071227 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C2010Du17281
