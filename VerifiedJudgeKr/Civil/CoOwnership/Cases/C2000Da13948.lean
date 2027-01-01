import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2001-12-11 선고 2000다13948 (부당이득금반환)

원문: precedent-kr `민사/대법원/대법원_2001-12-11_2000다13948.md` (sha256 `a4b09576f8e5ac40…`).
문장 대장: `docs/coown265/ledger/2000다13948.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2000Da13948

namespace I1

/-!
## 쟁점 2000다13948-1 — 보정용

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s8] 원문: "원고들에게 피고가 이득한 차임 상당의 부당이득 중 원고들의 각 소유지분 비율에 상당하는 부분을 반환할 의무가 있다고 판단하고"

**미증명** (no_facts): UnjustGain과 GainElements에 필요한 구절이 모자란다. 피고가 토지 지분을 가졌다는 말은 피고의 주장 안에만 있고(s8 "피고 역시 이 사건 토지의 지분을 소유하고 있으므로 부당이득이 발생하지 아니한다는 피고의 주장"), 토지 일부의 점유·사용이 배타적이라거나 원고들이 그 사용에 동의하지 않았다고 인정한 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고들을 포함한 21명의 공유인 이 사건 토지" -/
  f1 : w.claimantCoOwner = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2000다13948-2 — 보정용

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s11] 원문: "피고는 일부 지분만의 공유자라고 하더라도 위 지하 1호의 전체 면적에 관한 부당이득을 반환할 의무가 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피고와 소외 회사는 위 지하 1호의 공동소유자로서, 상가아파트 건물의 부지인 이 사건 토지의 일부를 위 건물 중 위 지하 1호의 면적이 차지하는 비율에 따라 점유·사용함으로써" -/
  f1 : w.jointlyUsed = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "차임 상당의 이득을 얻고 이 사건 토지의 공유자인 원고들에게 동액 상당의 손해를 가하였다고 할 것이므로" -/
  a1 : w.gainEstablished

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : w.jointSpecial ≠ some true → JointGainWhole w := by
  intro h
  exact ⟨hf.f1, ha.a1, h⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    jointlyUsed := some true
    gainEstablished := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CoOwnership.Cases.C2000Da13948
