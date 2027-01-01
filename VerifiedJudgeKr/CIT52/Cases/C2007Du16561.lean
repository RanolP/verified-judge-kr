import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2009-10-29 선고 2007두16561 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-10-29_2007두16561.md` (sha256 `0a77f30a749db215…`).
원심: 서울고등법원 2007-07-10 선고 2006누27320, precedent-kr `세무/하급심/서울고등법원_2007-07-10_2006누27320.md` (sha256 `e587f4672eea74a1…`).
제1심: 서울행정법원 2006-10-17 선고 2006구합8242, precedent-kr `세무/하급심/서울행정법원_2006-10-17_2006구합8242.md` (sha256 `8e5c77f2b6136658…`).
문장 대장: `docs/cit52/ledger/2007두16561.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2007Du16561

namespace I1

/-!
## 쟁점 2007두16561-1 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s10] 원문: "그와 관련하여 지급이자를 손금불산입하거나 인정이자를 익금산입할 수 없음에도"

이 판결이 스스로 세운 법리로 증명함: claim_held
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "그 회수 지연을 비정상적인 행위로 보아 부당행위계산부인을 하여 인정이자를 익금산입한 처분" -/
  f1 : w.form = .nonCollection

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "소외 6에 대하여 그에 따른 구상금채권을 포기하였다고 보았음에도" -/
  a2 : w.claimHeld = false

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Denied w := by
  apply not_denied_of_not_type
  simp [TypeMet, hf.f1, ha.a2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .nonCollection
    claimHeld := false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨?_, ?_⟩ <;> constructor <;> first | rfl | trivial | decide | (simp [model, World.base]; done) | exact Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩ | (simp [model, World.base, Benefit, ComparableOk]; done)

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2007Du16561
