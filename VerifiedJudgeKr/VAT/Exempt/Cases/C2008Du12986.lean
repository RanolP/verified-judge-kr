import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2011-05-13 선고 2008두12986 (부가 가치세 부과 처분 취소)

원문: precedent-kr `세무/대법원/대법원_2011-05-13_2008두12986.md` (sha256 `cc363ffe21b28d15…`).
문장 대장: `docs/vat26/ledger/2008두12986.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C2008Du12986

namespace I2

/-!
## 쟁점 2008두12986-2 — 보정용

법원의 결론: 면세 대상이 아니다
[s18] 원문: "이 사건 사업장폐기물 처리용역의 제공은 부가가치세 면제대상이 아님에도"

**미증명** (no_facts): 판결문은 면제대상이 아니라는 원심 판단을 가산세 판단의 전제로만 소개한다. 빠진 것: 어느 호의 면세를 다투었고 왜 아닌지에 대한 판단과 사실.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "대전광역시 일원에서 배출되는 폐기물의 처리업무를 수행하여 온 사실" -/
  f1 : w.activity = .wasteTreatment

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .wasteTreatment }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Exempt.Cases.C2008Du12986
