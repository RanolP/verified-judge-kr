import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1991-10-11 선고 91다12233 (전부금등)

원문: precedent-kr `민사/대법원/대법원_1991-10-11_91다12233.md` (sha256 `17964819aa194900…`).
문장 대장: `docs/seiz246/ledger/91다12233.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C91Da12233

namespace I1

/-!
## 쟁점 91다12233-1 — 검증용(사후 검증)

법원의 결론: 전부명령이 체납처분 압류액만큼만 효력이 없고 나머지에서는 효력이 있다
[s18] 원문: "금 6,798,840원 부분에 대하여서는 효력이 없다 할 것이나 나머지 금 7,701,160원 부분에 대하여서는 유효하다"

이 판결이 스스로 세운 법리로 증명함: tax_partial
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "동부산세무서장이 1988.11.25. 위 소외인에 대한 금 5,250,740원의 체납부가가치세와 동 가산금채권에 기하여 위 임차보증금반환채권 중 체납세액상당액을 압류하였고, 부산 제3지구 의료보험조합이 같은 해 12.21. 위 소외인에 대한 금 1,548,100원의 체납의료보험료채권에 기하여 위 임차보증금반환채권 중 체납의료보험료 상당액을 압류하였으며, 그 후 1989.1.4. 원고의 위 소외인에 대한 금 14,500,000원 대여금채권의 집행력 있는 공정증서정본에 기하여 부산지방법원 88타기12944, 12945호로 위 임차보증금반환채권 전액에 대하여 압류 및 전부명령이 발하여 지고 1.9. 위 결정정본이 피고에게 송달된" -/
  f1 : w.rivals = [{ kind := .tax, whole := some false, amount := some 5250740, timing := some .before }, { kind := .tax, whole := some false, amount := some 1548100, timing := some .before }]
  /-- [s9] 원문: "위 임차보증금반환채권 전액에 대하여 압류 및 전부명령이 발하여 지고" -/
  f2 : w.order = some .transfer
  /-- [s9] 원문: "소외인의 피고에 대한 금 14,500,000원의 임차보증금반환채권" -/
  f3 : w.claimAmount = some 14500000
  /-- [s9] 원문: "위 임차보증금반환채권 전액에 대하여 압류 및 전부명령이 발하여 지고" -/
  f4 : w.seizedWhole = some true
  /-- [s9] 원문: "원고의 위 소외인에 대한 금 14,500,000원 대여금채권의 집행력 있는 공정증서정본에 기하여" -/
  f5 : w.priority = some false

theorem holding (w : World) (hf : Findings w) : PartOverlapBy w 6798840 := by
  have h : liveSum w w.rivals = 6798840 := by
    simp [hf.f1, liveSum, Rival.live, Rival.arrived, Rival.lapsed]
    try decide
  refine ⟨hf.f2, by simp [hf.f5], by simp [hf.f1], hf.f4, ?_, h.symm, by decide, 14500000, hf.f3, by decide⟩
  intro r hr
  rw [hf.f1] at hr
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
  rcases hr with rfl | rfl
  · exact ⟨by simp [Rival.live, Rival.arrived, Rival.lapsed], rfl, rfl, 5250740, rfl⟩
  · exact ⟨by simp [Rival.live, Rival.arrived, Rival.lapsed], rfl, rfl, 1548100, rfl⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    rivals := [{ kind := .tax, whole := some false, amount := some 5250740, timing := some .before }, { kind := .tax, whole := some false, amount := some 1548100, timing := some .before }]
    claimAmount := some 14500000
    seizedWhole := some true
    priority := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C91Da12233
