import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 2010-09-30 선고 2010두8423 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-09-30_2010두8423.md` (sha256 `01df5bdff6d340b1…`).
문장 대장: `docs/farm69/ledger/2010두8423.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C2010Du8423

namespace I4

/-!
## 쟁점 2010두8423-4 — 보정용

법원의 결론: 비과세·감면 요건을 갖추지 못했다(제외 사유 해당 포함)
[s48] 원문: "원심이 같은 취지에서 ‘1/2 이상의 자기 노동력’의 의미를 문리대로 해석하여 증거 및 사실관계를 판단한 것은 정당하고"

**미증명** (no_facts): 상고이유 제4점 판단(s47-s49)은 원심이 ‘1/2 이상의 자기 노동력’을 문리대로 해석해 증거와 사실관계를 판단한 것이 정당하다고만 하고, 원고가 상시 종사하지도 농작업의 2분의 1 이상을 자기 노동력으로 하지도 않았다는 인정·판단 구절을 적지 않았다. s45의 같은 취지 구절은 비사업용 토지 중과(구 소득세법 제104조의3, 소득세법 시행령 제168조의6에서 규정하는 기간)에 관한 것이어서 조특법 제69조의 직접 경작(¬ w.fullTime, ¬ w.halfOwnLabor)의 근거로 삼지 않았다. s41의 원심 판단(직접 경작 인정 부족)도 중과세 쟁점에 관한 것이고 대법원이 입증책임을 전도했다고 지적했다(s43). 양도일, 경작 기간도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 조세특례제한법(2008. 12. 29. 법률 제9276호로 개정되기 전의 것) 제69조 제1항" -/
  f1 : w.basis = .stta69
  /-- [m3] 원문: "구 조세특례제한법 시행령(2009. 2. 4. 대통령령 제21307호로 개정되기 전의 것) 제66조 제4항" -/
  f2 : w.decreeBefore = some 21307

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.basis = .stta69 ∧ DirectOn w := by
  exact ⟨hf.f1, by simp [DirectOn, VersionOn, hf.f2]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .stta69
    decreeBefore := some 21307 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.PIT.Farm.Cases.C2010Du8423
