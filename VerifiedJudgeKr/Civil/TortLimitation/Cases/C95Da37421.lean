import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1997-12-16 선고 95다37421 (구상금)

원문: precedent-kr `민사/대법원/대법원_1997-12-16_95다37421.md` (sha256 `c1a911adf1275249…`).
문장 대장: `docs/tort766/ledger/95다37421.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C95Da37421

namespace I1

/-!
## 쟁점 95다37421-1 — hold-out(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s10] 원문: "이미 소멸시효가 완성되었다고 주장하는 피고들의 항변을 받아들여 원고의 이 사건 청구를 배척하였음은 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "위 소외인이 피고들에 대하여 가지는 손해배상청구권은 불법행위로 인한 것임이 분명하므로" -/
  f1 : w.basis = .tort
  /-- [s10] 원문: "1994. 5. 2. 소가 제기된" -/
  f2 : w.claimDate = some 19940502

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "1991. 4. 8. 영업용 택시를 운전하던 중 피고들에 의하여 입게 된 상해를 업무상 재해로 인정하고 위 소외인에게 이 사건 보험급여를 하였다는 것이어서, 위 소외인이 피고들에 대하여 가지는 손해배상청구권은 불법행위로 인한 것임이 분명하므로, 원심이 그러한 전제하에 위 소외인은 특별한 사정이 없는 한 위와 같이 상해를 입을 당시 그 손해 및 가해자를 알았다고 보아" -/
  a1 : w.knewOn 19910408

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lapsed w := by
  exact lapsed_of_short w (short_lapsed_intro w 19910408 19940502 hf.f1 ha.a1 hf.f2 (by decide))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19940502
    knewOn := fun d => d = 19910408 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C95Da37421
