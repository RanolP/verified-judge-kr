import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2022-12-29 선고 2018두59182 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-12-29_2018두59182.md` (sha256 `7ed003f92656bf1c…`).
원심: 서울고등법원 2018-08-22 선고 2018누32929, precedent-kr `세무/하급심/서울고등법원_2018-08-22_2018누32929.md` (sha256 `f7a3f6dfe1d48a38…`).
제1심: 서울행정법원 2017-12-07 선고 2016구합79335, precedent-kr `세무/하급심/서울행정법원_2017-12-07_2016구합79335.md` (sha256 `139828c42c9f8663…`).
문장 대장: `docs/cit52/ledger/2018두59182.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2018Du59182

namespace I1

/-!
## 쟁점 2018두59182-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s30] 원문: "필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 법원은 합병당사법인 양쪽 주식을 함께 보유한 법인에 대해서는 손실과 이익을 통산하여 실질적으로 분여한 이익이 있는지 밝혀야 한다는 법리만 세우고, 원고가 실질적으로 이익을 분여했는지는 판단하지 않은 채 심리 미진으로 파기환송했다. 합병의 불공정, 분여 이익의 금액은 피고가 본 내용(s12)일 뿐 법원의 인정이 아니고, 상대방(헤마토의 다른 주주들)과의 특수관계를 말하는 인정사실도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2018. 12. 24. 법률 제16008호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 16008
  /-- [m1] 원문: "구 법인세법 시행령(2019. 2. 12. 대통령령 제29529호로 개정되기 전의 것)" -/
  f2 : w.decreeBefore = some 29529
  /-- [s10] 원문: "헤마토의 문화예술 사업부문을 분할합병하였다" -/
  f3 : w.form = .capital
  /-- [s10] 원문: "천해지는 2013. 11. 28. 헤마토의 문화예술 사업부문을 분할합병하였다" -/
  f4 : w.actDate = 20131128

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 16008
    decreeBefore := some 29529
    form := .capital
    actDate := 20131128 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2018Du59182
