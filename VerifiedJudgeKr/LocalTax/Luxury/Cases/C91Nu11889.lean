import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1992-04-28 선고 91누11889 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-04-28_91누11889.md` (sha256 `5e3b19e21b0c6e89…`).
문장 대장: `docs/lux13/ledger/91누11889.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C91Nu11889

namespace I1

/-!
## 쟁점 91누11889-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s9] 원문: "피고가 원고에게 위 디스코클럽이 지방세법 제112조 제2항 소정의 고급오락장에 해당한다 하여 취득세를 중과세하는 이 사건 처분을 한 것은 정당하다"

**미증명** (no_facts): 무도유흥음식점 영업장소의 호에 든다는 것(DanceVenue w)까지는 사실에서 증명된다. 그러나 취득 당시 실제 영업 중이었다거나 현황이 영업장의 실체를 갖추었다고 단정한 구절이 없다(s9는 '디스코클럽이 있다'고만 하고, s11은 '영업을 하였고 … 실체를 갖추고 있었다면'이라는 가정형 법리 문장이다). 또 취득한 '이 사건 부동산' 가운데 문제된 물건이 건축물인지 토지인지, 토지가 부속토지인지 말하는 구절도 없어 Used w와 Attached w를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1989.7.10. 이 사건 부동산을 공동으로 취득하였는데" -/
  f1 : w.date = some 19890710
  /-- [s9] 원문: "취득세를 중과세하는 이 사건 처분을 한 것" -/
  f2 : w.tax = .acquisition
  /-- [s9] 원문: "피고가 원고에게 위 디스코클럽이 지방세법 제112조 제2항 소정의 고급오락장에 해당한다 하여" -/
  f3 : w.ground = .entertainment
  /-- [s9] 원문: "그 건물의 3,4층에 무도유흥접객업 영업장소인 디스코클럽이 있다는 것인바" -/
  f4 : w.venue = .danceBar
  /-- [s10] 원문: "위 시행령과 시행규칙은 원고가 이 사건 부동산을 취득한 후인 1989.8.24. 대통령령 제12783호와 같은해 11.13. 내무부령 제499호로 개정된 것이어서" -/
  f5 : w.decreeBefore = some 12783
  /-- [s10] 원문: "위 시행령과 시행규칙은 원고가 이 사건 부동산을 취득한 후인 1989.8.24. 대통령령 제12783호와 같은해 11.13. 내무부령 제499호로 개정된 것이어서" -/
  f6 : w.ruleBefore = some 499

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : DanceVenue w := by
  exact .danceOld ⟨by simp [DecreeV, inForce, hf.f5], by simp [RuleV, inForce, hf.f6]⟩ (Or.inl hf.f4)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    date := some 19890710
    venue := .danceBar
    decreeBefore := some 12783
    ruleBefore := some 499 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C91Nu11889
