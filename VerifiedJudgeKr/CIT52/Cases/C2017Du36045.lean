import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2022-01-27 선고 2017두36045 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-01-27_2017두36045.md` (sha256 `3866505175acf659…`).
원심: 서울고등법원 2017-01-10 선고 2016누59593, precedent-kr `세무/하급심/서울고등법원_2017-01-10_2016누59593.md` (sha256 `bb3867665608c402…`).
제1심: 인천지방법원 2016-07-14 선고 2015구합52412, precedent-kr `세무/하급심/인천지방법원_2016-07-14_2015구합52412.md` (sha256 `05bd0bd16d7366ba…`).
문장 대장: `docs/cit52/ledger/2017두36045.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2017Du36045

namespace I1

/-!
## 쟁점 2017두36045-1 — 검증용(사후 검증)

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s42] 원문: "채권을 보유하고 있음을 전제로 지급이자를 손금불산입하고 인정이자를 익금산입한 부분은 위법하다"

이 판결이 스스로 세운 법리로 증명함: claim_held
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2010. 12. 30. 법률 제10423호로 개정되기 전의 것) 제28조 제1항 제4호 (나)목, 제52조" -/
  f1 : w.lawBefore = some 10423
  /-- [m1] 원문: "구 법인세법 시행령(2008. 2. 22. 대통령령 제20619호로 개정되기 전의 것) 제88조 제1항 제6호, 제9호" -/
  f2 : w.decreeBefore = some 20619
  /-- [s42] 원문: "건설비 상당의 채권을 보유하고 있음을 전제로 지급이자를 손금불산입하고 인정이자를 익금산입한 부분" -/
  f3 : w.form = .nonCollection

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s41] 원문: "원고가 국가에 대하여 이 사건 철도역사에 관한 건설비 상당의 채권을 보유하고 있다고 볼 수 없다" -/
  a1 : w.claimHeld = false

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Denied w := by
  intro ⟨_, ht, _⟩
  simp [TypeMet, hf.f3, ha.a1] at ht

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10423
    decreeBefore := some 20619
    form := .nonCollection
    claimHeld := false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2017Du36045
