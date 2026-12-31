import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 1992-02-25 선고 91누1950 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-02-25_91누1950.md` (sha256 `ced3bbb9228a36da…`).
원심: 서울고등법원 1991-01-18 선고 90구11204, precedent-kr `세무/하급심/서울고등법원_1991-01-18_90구11204.md` (sha256 `4e9c55607efcf36f…`).
문장 대장: `docs/cit28/ledger/91누1950.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C91Nu1950

namespace I1

/-!
## 쟁점 91누1950-1 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s9] 원문: "같은 취지에서 나온 원심판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: leased_land_building
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [원심 서울고등법원 1991-01-18 선고 90구11204 · a7] 원문: "이 사건 대지라고 한다)를 소외 조양물산 주식회사에게 임대한 사실"
  상급심이 수긍함: [s9] "같은 취지에서 나온 원심판단은 정당하고" -/
  f1 : w.landLeased = true
  /-- [원심 서울고등법원 1991-01-18 선고 90구11204 · a7] 원문: "이 사건 대지상에 지하 3층 지상 12층의 철근콘크리트조 슬라브 업무시설용 건물을 신축"
  상급심이 수긍함: [s9] "같은 취지에서 나온 원심판단은 정당하고" -/
  f2 : w.buildingOnLand = some true
  /-- [원심 서울고등법원 1991-01-18 선고 90구11204 · a7] 원문: "소외회사는 1984.1.14. 원고의 승낙을 받고 이 사건 대지상에 지하 3층 지상 12층의 철근콘크리트조 슬라브 업무시설용 건물을 신축"
  상급심이 수긍함: [s9] "같은 취지에서 나온 원심판단은 정당하고" -/
  f3 : w.buildingOwnerDiffers = true
  /-- [원심 서울고등법원 1991-01-18 선고 90구11204 · a7] 원문: "1988사업년도에 지급한 이자 중 이 사건 대지에 해당하는"
  상급심이 수긍함: [s9] "같은 취지에서 나온 원심판단은 정당하고" -/
  f4 : w.fiscalYear = some 1988

theorem holding (w : World) (hf : Findings w) : ¬ LeasedBareLand w := by
  rintro ⟨_, h | ⟨_, h⟩⟩
  · rw [hf.f2] at h
    cases h
  · exact absurd (h 1988 hf.f4) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    landLeased := true
    buildingOnLand := some true
    buildingOwnerDiffers := true
    fiscalYear := some 1988 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C91Nu1950
