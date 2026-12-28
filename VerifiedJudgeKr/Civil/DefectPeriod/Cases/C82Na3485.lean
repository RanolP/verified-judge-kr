import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 서울고등법원 1983-02-24 선고 82나3485 (손해배상청구사건)

원문: precedent-kr `민사/하급심/서울고등법원_1983-02-24_82나3485.md` (sha256 `48ef005069b9e523…`).
문장 대장: `docs/sale573/ledger/82나3485.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C82Na3485

namespace I1

/-!
## 쟁점 82나3485-1 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s11] 원문: "위 공사가 종료된 1979. 11.초부터 1년내임이 역수상 명백한"

**미증명** (no_facts): 법정기간 안의 행사(Timely)는 증명되나, 계약이 담보기간도 1년으로 정했다. 그 약정기간의 도과를 배제하려면 필요한 인도일의 관계, 하자를 숨겼는지 등의 인정이 없어 법원의 결론 전체(책임을 면할 수 없다)까지는 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "정원공사를 피고가 맡아 완성하되, 공사비는 금 8,500,000원, 공사기간은 1977. 3. 말일부터 같은해 9. 10.까지로 하며 수급인의 하자담보기간은 1년으로 하는 내용의 도급계약을 맺은 사실" -/
  f1 : w.basis = some .work
  /-- [s11] 원문: "수급인의 하자담보기간은 1년으로 하는 내용의 도급계약" -/
  f2 : w.clause = some (.liability 12)
  /-- [s11] 원문: "공사가 지연되어 1979. 11.초경에야 위 공사를 완성하였으며" -/
  f3 : w.finished.notBefore = some 19791101
  /-- [s11] 원문: "1980. 6. 20. 원고가 피고의 하자담보책임을 전제로 한 이 사건 소를 제기하였음이 기록상 명백" -/
  f4 : w.sued = onDay 19800620
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.destroyed = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : NoRuin w ∧ StartFrom w 19791101 ∧ ExercisedBy w 19800620 ∧ Within 19791101 19800620 12 := by
  have _ := hf.f2
  exact ⟨fun _ => Or.inr hf.f5, Or.inr (Or.inr (Or.inr ⟨hf.f1, Or.inr hf.f3⟩)), Or.inr (by simp [hf.f4, onDay]), by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .work
    clause := some (.liability 12)
    finished := ⟨some 19791101, none⟩
    sued := onDay 19800620 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C82Na3485
