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

법원의 결론: 압류 경합으로 무효가 되지 않는다
[s18] 원문: "나머지 금 7,701,160원 부분에 대하여서는 유효하다"

**미증명** (rule_conflict): 체납처분 압류 두 건이 먼저 있고 원고가 채권 전액을 압류했으므로 규칙은 제235조 제2항에 따라 전부명령 전체가 무효라고 한다(OverlapVoid). 법원은 일부에 대한 체납처분 압류의 효력은 채권 전액으로 확장되지 않아 6,798,840원 부분만 효력이 없고 나머지 7,701,160원 부분의 전부명령은 유효하다고 했다. 규칙에는 체납처분 압류의 효력이 확장되지 않는다는 법리도, 전부명령이 일부만 유효하다는 결론도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "동부산세무서장이 1988.11.25. 위 소외인에 대한 금 5,250,740원의 체납부가가치세와 동 가산금채권에 기하여 위 임차보증금반환채권 중 체납세액상당액을 압류하였고, 부산 제3지구 의료보험조합이 같은 해 12.21. 위 소외인에 대한 금 1,548,100원의 체납의료보험료채권에 기하여 위 임차보증금반환채권 중 체납의료보험료 상당액을 압류하였으며, 그 후 1989.1.4. 원고의 위 소외인에 대한 금 14,500,000원 대여금채권의 집행력 있는 공정증서정본에 기하여 부산지방법원 88타기12944, 12945호로 위 임차보증금반환채권 전액에 대하여 압류 및 전부명령이 발하여 지고 1.9. 위 결정정본이 피고에게 송달된" -/
  f1 : w.rivals = [{ kind := .tax, amount := some 5250740, timing := some .before }, { kind := .tax, amount := some 1548100, timing := some .before }]
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.priority = none
  /-- [s9] 원문: "소외인의 피고에 대한 금 14,500,000원의 임차보증금반환채권" -/
  f3 : w.claimAmount = some 14500000
  /-- [s9] 원문: "위 임차보증금반환채권 전액에 대하여 압류 및 전부명령이 발하여 지고" -/
  f4 : w.seizedWhole = some true
  /-- [s9] 원문: "1989.1.4. 원고의 위 소외인에 대한 금 14,500,000원 대여금채권의 집행력 있는 공정증서정본에 기하여 부산지방법원 88타기12944, 12945호로 위 임차보증금반환채권 전액에 대하여 압류 및 전부명령이 발하여 지고 1.9. 위 결정정본이 피고에게 송달된" -/
  f5 : w.servedOn = some 19890109

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : liveSum w w.rivals = 6798840 ∧ ∃ c, w.claimAmount = some c ∧ c - liveSum w w.rivals = 7701160 := by
  have h : liveSum w w.rivals = 6798840 := by
    simp [hf.f1, liveSum, Rival.live, Rival.arrived, Rival.lapsed]
    try decide
  refine ⟨h, 14500000, hf.f3, ?_⟩
  rw [h]
  decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rivals := [{ kind := .tax, amount := some 5250740, timing := some .before }, { kind := .tax, amount := some 1548100, timing := some .before }]
    claimAmount := some 14500000
    seizedWhole := some true
    servedOn := some 19890109 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C91Da12233
