import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1998-11-10 선고 98다34126 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1998-11-10_98다34126.md` (sha256 `fe1bd28107a3d248…`).
문장 대장: `docs/tort766/ledger/98다34126.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C98Da34126

namespace I2

/-!
## 쟁점 98다34126-2 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s22] 원문: "자체 감사의 종료시점인 1993. 11. 30.부터 이 사건 손해배상청구권의 단기시효가 진행된다고 봄이 상당할 것이다"

이 판결이 스스로 세운 법리로 증명함: rep_complicit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "1995. 5. 9.에 이 사건 소가 제기되었음이 기록상 명백하여" -/
  f1 : w.claimDate = some 19950509
  /-- [s10] 원문: "피고 1이 원고 조합의 조합장으로서 원고 조합의 직원들인 피고 8, 피고 2, 피고 6이 조합원들로부터 위탁받아 관리하던 대출 담보물인 이 사건 인삼을 대출금의 상환 없이 부당 출고하는 정을 알면서도 이를 방지하는 제반 조치를 취하지 아니한 채 묵인 내지 방치한 사실을 인정한 다음, 공동불법행위를 한 당사자로서" -/
  f3 : w.repComplicit = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "원고 조합의 감사들은 그 동안 피고들의 비리를 모르고 지내다가 1993. 11. 중순경 처음으로 당시 원고 조합의 조합장이던 피고 1로부터 자체 비리에 대한 감사요청을 받고" -/
  a1 : ∀ d, w.guardKnew d → 19931101 ≤ d

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ShortInTime w := by
  refine ⟨19950509, hf.f1, not_done_of_unknown (n := 19931101) (fun e he => ?_) (by decide)⟩
  exact .repComplicit hf.f3 (fun h => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le he (ha.a1 e h)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19950509
    repComplicit := true
    guardKnew := fun d => 19931101 ≤ d }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl⟩, ⟨fun _ h => h⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C98Da34126
