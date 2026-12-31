import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2001-12-11 선고 2000두2167 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2001-12-11_2000두2167.md` (sha256 `ccad565040d0d00f…`).
문장 대장: `docs/devcharge5/ledger/2000두2167.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2000Du2167

namespace I1

/-!
## 쟁점 2000두2167-1 — 보정용

법원의 결론: 개발부담금 부과 대상 사업의 요건을 갖추지 못했다(또는 부과 대상에서 빠진다)
[s9] 원문: "양자의 면적을 합산할 수 없다고 하여 이 사건 부과처분을 위법하다고 본 것은 결국 옳고"

**미증명** (rule_gap): 순환: 다툰 쟁점이 두 사업을 실질적으로 하나의 사업으로 보아 합산할 수 있는지다. 법원은 앞 사업의 개발이익이 토지 분할로 이미 소외 1에게 귀속됐다는 이유로 부정했는데, 그 귀속에서 ¬ splitInSubstance를 끌어내는 규칙이 없다. 평가를 전제로 받으면 결론을 되풀이하게 된다. 인가일과 뒤 사업에서 지목이 바뀐 면적을 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고의 사실상의 지목변경으로 인한 개발이익" -/
  f1 : w.kind = some .landCategory
  /-- [s7] 원문: "원고는 분할 후 (주소 1 생략) 답 400㎡ 지상에 청소년유기장 96.25㎡ 및 수리점 77.25㎡를 건축한 사실" -/
  f2 : w.built = some true
  /-- [s7] 원문: "소외 1 단독소유인 (주소 2 생략) 답 776㎡로 분할되었고" -/
  f3 : w.otherArea = some 77600
  /-- [s7] 원문: "원고의 위 각 개발사업의 시행이 2년 5개월 여의 간격을 두고" -/
  f4 : w.sameEntity = some true
  /-- [s7] 원문: "원고의 위 각 개발사업의 시행이 2년 5개월 여의 간격을 두고" -/
  f5 : w.within5Years = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .landCategory
    built := some true
    otherArea := some 77600
    sameEntity := some true
    within5Years := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2000Du2167
