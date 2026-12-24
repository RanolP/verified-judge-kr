import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2013-06-28 선고 2013두932 (부가가치세 부과처분 무효확인등)

원문: precedent-kr `세무/대법원/대법원_2013-06-28_2013두932.md` (sha256 `82c5a8f9739b5ba9…`).
문장 대장: `docs/vat26/ledger/2013두932.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C2013Du932

namespace I3

/-!
## 쟁점 2013두932-3 — 보정용

법원의 결론: 면세 대상이다
[s20] 원문: "원심의 판단은 정당하고"

**미증명** (rule_gap): '거래 관행상 통상적으로 부수'(시행령 제3조 제2호)가 곧 다툼인데, 다수 장례식장의 공급 사실에서 그것을 끌어내는 일반 기준이 없다. 또 주된 장의용역과 부수 음식물을 함께 담는 World가 없어 주된 공급의 면세는 이 규칙에서 따로 표현되지 않는다(rules_notes.md).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고가 을지병원 장례식장(이하 ‘이 사건 장례식장’이라 한다)을 임차·운영하면서" -/
  f1 : w.suppliesMain = true
  /-- [s10] 원문: "음식물 제공용역(이하 ‘이 사건 음식물 제공용역’이라 한다)을 공급하고" -/
  f2 : w.activity = .funeralFood
  /-- [s18] 원문: "장의용역을 제공하면서 동시에 빈소를 찾는 조문객들에게 조문에 필요한 범위 내에서 음식물" -/
  f3 : w.widespreadPractice = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suppliesMain := true
    activity := .funeralFood
    widespreadPractice := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.VAT.Exempt.Cases.C2013Du932
