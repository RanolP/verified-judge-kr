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
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(1998. 12. 31. 법률 제5615호로 개정되기 전의 것) 제138조 제1항 제3호" -/
  f1 : w.lawBefore = some 5615
  /-- [m1] 원문: "구 지방세법 시행령(1998. 12. 31. 대통령령 제15982호로 개정되기 전의 것) 제101조 제1항 제3호" -/
  f2 : w.decreeBefore = some 15982
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "구 지방세법 시행령 제101조 제1항 제3호 소정의 ‘사회간접자본시설사업’에 해당하고" -/
  a1 : w.exemptIndustry
  /-- [s9] 원문: "이 사건 토지 및 건물 중 직접 사용분을 경기지점의 사무실, 즉 도시가스사업을 영위하기 위한 사무실로 사용하고 있는 이상" -/
  a2 : w.directUse

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ExemptUse w := by
  exact ⟨ha.a1, ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5615
    decreeBefore := some 15982
    exemptIndustry := True
    directUse := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C2005Du166
