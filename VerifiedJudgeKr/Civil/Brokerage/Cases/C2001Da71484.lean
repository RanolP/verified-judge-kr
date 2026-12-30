import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2002-02-05 선고 2001다71484 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2002-02-05_2001다71484.md` (sha256 `ce8bc0471c42868d…`).
문장 대장: `docs/broker33/ledger/2001다71484.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2001Da71484

namespace I1

/-!
## 쟁점 2001다71484-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s7] 원문: "원심판결에는 위 조항의 적용 범위에 관한 법리를 오해한 위법이 있다고 아니할 수 없다"

**미증명** (court_undetermined): 수수료를 주지 않았어도 확인·설명의무와 배상책임이 소멸하지 않는다고 했을 뿐, 의무 위반과 배상책임이 있는지는 판단하지 않고 환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "중개업자인 피고" -/
  f1 : w.defendant = some .broker
  /-- [s8] 원문: "임차인이 될 원고" -/
  f2 : w.clientSide = some .acquirer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.defendant = some .broker ∧ ∀ b, (DutyBreach { w with feePaid := b } ↔ DutyBreach w) ∧ (BrokerLiable { w with feePaid := b } ↔ BrokerLiable w) := by
  exact ⟨hf.f1, fun b => ⟨Iff.rfl, Iff.rfl⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .broker
    clientSide := some .acquirer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2001Da71484
