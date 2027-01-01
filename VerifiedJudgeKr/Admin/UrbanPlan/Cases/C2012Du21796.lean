import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2013-07-12 선고 2012두21796 (도시계획시설사업실시계획인가처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2013-07-12_2012두21796.md` (sha256 `7f9540c8cef6ffe2…`).
문장 대장: `docs/plan48/ledger/2012두21796.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2012Du21796

namespace I1

/-!
## 쟁점 2012두21796-1 — 검증용(사후 검증)

법원의 결론: 시설결정의 흠을 실시계획 인가의 위법 사유로 삼을 수 없다
[s12] 원문: "원심의 위와 같은 판단은 정당하고, 거기에 헌법재판소의 헌법불합치결정의 효력에 관한 법리를 오해한 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: sports_clause_interim
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 국토의 계획 및 이용에 관한 법률(2011. 4. 14. 법률 제10599호로 개정되기 전의 것) 제2조 제6호 (라)목" -/
  f1 : w.law = some .land
  /-- [m1] 원문: "구 국토의 계획 및 이용에 관한 법률(2011. 4. 14. 법률 제10599호로 개정되기 전의 것) 제2조 제6호 (라)목" -/
  f2 : w.lawBefore = some 10599
  /-- [s16] 원문: "이 사건 골프장과 같은 대중제 골프장의 경우" -/
  f3 : w.facility = some .sports
  /-- [s11] 원문: "원고가 취소를 구하는 이 사건 도시계획시설사업 실시계획 변경인가처분" -/
  f4 : w.planApproved = some true

theorem holding (w : World) (hf : Findings w) : SportsClauseApplies w := by
  exact ⟨hf.f1, hf.f3, 10599, hf.f2, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .land
    lawBefore := some 10599
    facility := some .sports
    planApproved := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C2012Du21796
