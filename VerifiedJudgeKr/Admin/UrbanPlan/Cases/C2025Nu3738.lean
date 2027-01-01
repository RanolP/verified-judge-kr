import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 서울고등법원 2025-12-11 선고 2025누3738 (재산세등 부과처분 취소)

원문: precedent-kr `일반행정/하급심/서울고등법원_2025-12-11_2025누3738.md` (sha256 `d7f0b11c41385e58…`).
문장 대장: `docs/plan48/ledger/2025누3738.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2025Nu3738

namespace I1

/-!
## 쟁점 2025누3738-1 — 검증용(사후 검증)

법원의 결론: 도시계획시설결정이 효력을 잃었다
[s45] 원문: "이 사건 각 토지에 관한 도시계획시설결정은 2020. 7. 1.에 그 효력을 상실하였다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "이 사건 각 토지는 1972. 7. 6. 서울특별시장에 의하여 그 당시 시행되던 구 도시계획법 등에 근거하여 서울특별시 고시 제89호(이하 ‘이 사건 고시’라 한다)로 도시계획시설(도로) 결정 및 지형도면이 고시된 사실이 인정된다" -/
  f1 : w.decidedOn = some 19720706
  /-- [s46] 원문: "2020. 7. 1. 이후" -/
  f2 : w.asOf = some 20200701
  /-- [s33] 원문: "그 당시 시행되던 구 도시계획법 등에 근거하여" -/
  f4 : w.underOldNulp = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s44] 원문: "2020. 6. 30.까지 그 시설의 설치에 관한 도시계획시설사업이 시행되지 아니하였다" -/
  a1 : w.startedInTime = some false

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lapsed w := by
  exact Or.inl ⟨19720706, 20200701, hf.f1, hf.f2, Or.inl ⟨hf.f4, Or.inl (by simp [LapseDue])⟩, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decidedOn := some 19720706
    asOf := some 20200701
    startedInTime := some false
    underOldNulp := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C2025Nu3738
