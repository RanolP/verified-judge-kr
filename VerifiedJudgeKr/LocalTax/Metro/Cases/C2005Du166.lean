import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2005-12-08 선고 2005두166 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-12-08_2005두166.md` (sha256 `8580e62c0163c14f…`).
문장 대장: `docs/metro13/ledger/2005두166.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C2005Du166

namespace I1

/-!
## 쟁점 2005두166-1 — 보정용

법원의 결론: 중과하지 않는다
[s10] 원문: "원심의 위와 같은 인정과 판단은 정당하고, 거기에 상고이유에서 주장하는 바와 같이 대도시 내 법인중과세의 예외에 관한 법리를 오해하는 등의 위법이 있다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: exempt_business_facility, infra_operation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(1998. 12. 31. 법률 제5615호로 개정되기 전의 것) 제138조 제1항 제3호" -/
  f1 : w.lawBefore = some 5615
  /-- [m1] 원문: "구 지방세법 시행령(1998. 12. 31. 대통령령 제15982호로 개정되기 전의 것) 제101조 제1항 제3호" -/
  f2 : w.decreeBefore = some 15982
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s9] 원문: "원고 회사가 영위하는 사업인 도시가스사업법 제2조 소정의 일반도시가스사업" -/
  f4 : w.industry = some .infraOperation
  /-- [s9] 원문: "원고 회사가 도시가스사업을 영위하면서 이 사건 토지 및 건물 중 직접 사용분을 경기지점의 사무실, 즉 도시가스사업을 영위하기 위한 사무실로 사용하고 있는" -/
  f5 : w.useMode = some .officeOf

theorem holding (w : World) (hf : Findings w) : ExemptUse w := by
  refine ⟨?_, by simp [hf.f5]⟩
  simp only [ExemptIndustry, hf.f4]
  exact Or.inr (Or.inr ⟨15982, hf.f2, by decide⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5615
    decreeBefore := some 15982
    industry := some .infraOperation
    useMode := some .officeOf }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C2005Du166
