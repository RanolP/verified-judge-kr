import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 1990-09-28 선고 90누6064 (양도소득세분방위세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-09-28_90누6064.md` (sha256 `86ea71a9a365cfa8…`).
문장 대장: `docs/farm69/ledger/90누6064.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C90Nu6064

namespace I1

/-!
## 쟁점 90누6064-1 — hold-out(사후 검증)

법원의 결론: 비과세·감면 요건을 갖추었다
[s7] 원문: "같은 취지의 원심판단에 소론 사실오인이나 법리오해 등의 위법이 있다 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: actual_use, farm_taxable, hired_labor
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "소득세법 제5조 제6호 (라)목" -/
  f1 : w.basis = .pit5d
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s7] 원문: "1986.12. 소외 한국토지개발공사에 이를 매각하였는바" -/
  f3 : w.transferDate = some 19861200
  /-- [s7] 원문: "원고는 1975.12. 이를 취득한 후 계속 자기의 계산과 책임 아래 관리인을 고용하여 벼농사를 직영해왔으며 1981. 토지구획정리사업에 의하여 그 지목이 대지로 변경된 후에도 종전처럼 계속하여 벼농사를 직영하여 왔으나 1984. 말에 이르러 위 토지가 성토되어 수로가 끊김으로서 벼농사가 불가능하여 지자" -/
  f4 : { tiller := .hired, start := 19751231, stop := 19841200 } ∈ w.spells
  /-- [s7] 원문: "그때까지 위 지상에 향나무 약 400본이 식재, 경작되고 있었던 사실" -/
  f5 : w.tilledAtTransfer = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s7] 원문: "자기의 계산과 책임 아래 관리인을 고용하여 벼농사를 직영해왔으며" -/
  a1 : w.ownAccount

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Exempt w := by
  refine ⟨?_, not_excluded_of_before_1990 w hf.f1 ⟨_, hf.f3, by decide⟩⟩
  simp only [Requisite, hf.f1]
  refine ⟨years_of_mem w _ hf.f4 ⟨⟨Or.inl hf.f1, ha.a1⟩, ?_⟩ (by decide), Or.inl hf.f5, Or.inl ⟨⟨_, hf.f4⟩, Or.inl (by simp [hf.f1])⟩⟩
  simp only [HomeOk, hf.f1]
  refine Or.inl ?_
  simp only [ResidenceOff, VersionOff, hf.f2]
  exact ⟨_, hf.f3, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .pit5d
    transferDate := some 19861200
    tilledAtTransfer := some true
    spells := [{ tiller := .hired, start := 19751231, stop := 19841200 }]
    ownAccount := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Farm.Cases.C90Nu6064
