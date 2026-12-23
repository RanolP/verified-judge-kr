import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2012-10-25 선고 2010두17281 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-10-25_2010두17281.md` (sha256 `34e3cc3cc5a656a8…`).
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

**미증명** (no_facts): 판결문에 양도일이 없어 시행 시기(Since w 20060101)를 보일 수 없다. 또 이 사건 토지는 법 제104조의3 제1항 제1호 (나)목(도시지역 안의 농지)이 문제된 것인데, 그 호 해당과 기간 기준을 말하는 판단 구절(itemPeriod)이 없고 법원은 (나)목 단서의 제외 사유(편입일부터 소급하여 1년 이상 재촌·자경)에 해당하지 않는다고만 하였다. 원고들이 재촌·자경했다고 가정하고 판단했으므로 FarmAbsentee도 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "이 사건 부칙조항에 따라 이 사건 가중세율조항을 적용하여 이 사건 처분의 위법 여부를 판단한 것" -/
  f1 : w.applied = .nonBusinessLand
  /-- [s16] 원문: "이 사건 토지를 보유하다가 제3자에게 양도한 이 사건" -/
  f2 : w.asset = .realEstate
  /-- [s34] 원문: "원고들이 이 사건 토지를 2005. 12. 6. 취득한 때부터" -/
  f3 : w.acqDate = some 20051206

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    applied := .nonBusinessLand
    asset := .realEstate
    acqDate := some 20051206 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C2010Du17281
