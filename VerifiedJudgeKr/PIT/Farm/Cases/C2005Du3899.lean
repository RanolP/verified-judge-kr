import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 2006-02-23 선고 2005두3899 (양도소득세경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-02-23_2005두3899.md` (sha256 `4caeea0c1d9680ce…`).
문장 대장: `docs/farm69/ledger/2005두3899.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C2005Du3899

namespace I1

/-!
## 쟁점 2005두3899-1 — 보정용

법원의 결론: 비과세·감면 요건을 갖추지 못했다(제외 사유 해당 포함)
[s9] 원문: "같은 취지의 원심판단은 정당하고"

**미증명** (no_facts): 판결문은 환지예정지 지정일이 당초의 지정일이라는 법리(s8)와 원심판단이 정당하다는 결론(s9)만 적었다. 이 사건 토지의 당초 환지예정지 지정일, 환지계획 변경인가일, 양도일을 인정한 구절이 없어 ProvisionalExcluded w(지정일 + 3년 < 양도일)를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 조세특례제한법(2002. 12. 11. 법률 제6762호로 개정되기 전의 것) 제69조 제1항" -/
  f1 : w.basis = .stta69
  /-- [m1] 원문: "구 조세특례제한법 시행령(2002. 12. 30. 대통령령 제17829호로 개정되기 전의 것) 제66조 제2항 제2호" -/
  f2 : w.decreeBefore = some 17829

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .stta69
    decreeBefore := some 17829 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Farm.Cases.C2005Du3899
