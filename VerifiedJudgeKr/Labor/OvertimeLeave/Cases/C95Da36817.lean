import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 1996-05-28 선고 95다36817 (퇴직금)

원문: precedent-kr `민사/대법원/대법원_1996-05-28_95다36817.md` (sha256 `26ff249a67eeb749…`).
문장 대장: `docs/overt56/ledger/95다36817.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C95Da36817

namespace I1

/-!
## 쟁점 95다36817-1 — hold-out(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s10] 원문: "통상임금에 해당하는 임금이라 할 수 없다"

**미증명** (no_facts): 이 임금에 관한 부분이 파기환송되어(주문 s5) 2024. 12. 19.에 계속 중이었는지 판결문으로 알 수 없다. 규칙이 병행사건인지 모를 때 "아님"으로 보던 것을 고치면서 결론이 서지 않게 되어 내렸다. 병행사건이 아니라면 통상임금이 아니라는 조건부로만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "일반승무원의 경우 월간 실제 승무시간이 최저 승무시간인 30시간 이상인 경우에 한하여 지급되고" -/
  f1 : w.variesWithActual = some true
  /-- [s3] 원문: "서울고법 1995. 7. 7. 선고" -/
  f2 : w.lowerRuling = some 19950707

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.parallel = some false → NotOrdinary w := by
  intro hp
  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨⟨Or.inr ⟨_, hf.f2, by decide⟩, hp⟩, Or.inr (Or.inr (Or.inr hf.f1))⟩))))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    variesWithActual := some true
    lowerRuling := some 19950707 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C95Da36817
