import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 2003-01-10 선고 2001두4146 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-01-10_2001두4146.md` (sha256 `2692e9fcf2b93ac1…`).
문장 대장: `docs/pit101/ledger/2001두4146.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C2001Du4146

namespace I1

/-!
## 쟁점 2001두4146-1 — 보정용

법원의 결론: 처분이 위법하다(부인 요건 불충족 또는 시가 산정 위법)
[s9] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (other): 회피 목적(부당성)을 말하는 구절이 법원의 결론을 그대로 말하거나 뒤집은 것뿐이라 전제로 받지 않았다. 사실에서 끌어내는 규칙이 없다. ("정상적인 경제행위로 보여진다", 양도대금이 원고에게 귀속되었다고 볼 수 없다는 사정)
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1996. 12. 30. 법률 제5191호로 개정되기 전의 것) 제101조 제2항" -/
  f1 : w.lawBefore = some 5191
  /-- [s8] 원문: "법 제101조 제2항 소정의 부당행위계산 부인규정을 적용하여" -/
  f2 : w.basis = .art101
  /-- [s8] 원문: "증여받은 날부터 2년 이내에 이를 다시 타에 양도한 행위" -/
  f3 : w.deal = .giftThenResale
  /-- [s8] 원문: "차남인 소외 1에게" -/
  f4 : w.kin = some .child

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5191
    basis := .art101
    deal := .giftThenResale
    kin := some .child }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C2001Du4146
