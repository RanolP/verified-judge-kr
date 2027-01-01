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
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [원심 부산고등법원 2010-07-14 선고 2010누1873 · a15] 원문: "나머지 토지 2,429㎡는 비사업용 토지에 해당한다고 보아 중과세율 60%를 적용하여"
  상급심에서 파기·배척되지 않음: 대법원이 다투지 않고 전제한 원심·제1심의 처분 경위·인정사실이다. -/
  f1 : w.applied = .nonBusinessLand
  /-- [s16] 원문: "이 사건 토지를 보유하다가 제3자에게 양도한 이 사건" -/
  f2 : w.asset = .realEstate
  /-- [s34] 원문: "원고들이 이 사건 토지를 2005. 12. 6. 취득한 때부터" -/
  f3 : w.acqDate = some 20051206
  /-- [원심 부산고등법원 2010-07-14 선고 2010누1873 · a12] 원문: "2007. 12. 27. 글로리에너지 주식회사에"
  상급심에서 파기·배척되지 않음: 대법원이 다투지 않고 전제한 원심·제1심의 처분 경위·인정사실이다. -/
  f4 : w.transferDate = some 20071227
  /-- [원심 부산고등법원 2010-07-14 선고 2010누1873 · a12] 원문: "이 사건 토지를 농지로 사용하다가, 2007. 12. 27."
  상급심에서 파기·배척되지 않음: 대법원이 다투지 않고 전제한 원심·제1심의 처분 경위·인정사실이다. -/
  f5 : w.farmedLand = some true
  /-- [s34] 원문: "이 사건 토지가 2006. 11. 15. 도시지역에 편입된 이상" -/
  f6 : w.urbanDay = some 20061115

theorem holding (w : World) (hf : Findings w) : w.applied = .nonBusinessLand ∧ UrbanFarmNonBiz w := by
  exact ⟨hf.f1, hf.f2, hf.f5, 20051206, 20061115, 20071227, hf.f3, hf.f6, hf.f4, by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    applied := .nonBusinessLand
    asset := .realEstate
    acqDate := some 20051206
    transferDate := some 20071227
    farmedLand := some true
    urbanDay := some 20061115 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C2010Du17281
