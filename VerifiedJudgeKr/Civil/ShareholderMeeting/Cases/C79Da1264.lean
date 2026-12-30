import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1980-10-27 선고 79다1264 (주주총회결의취소)

원문: precedent-kr `민사/대법원/대법원_1980-10-27_79다1264.md` (sha256 `ef0e8262a071eb7a…`).
문장 대장: `docs/shmeet376/ledger/79다1264.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C79Da1264

namespace I1

/-!
## 쟁점 79다1264-1 — hold-out(사후 검증)

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s15] 원문: "이렇게 소집된 총회에서 한 결의는 부존재한다고 볼 수는 없고"

**미증명** (no_facts): 원고에게 주권발행대장의 주소로 통지했다는 사실만 있고 다른 주주들에게 통지했는지가 없어, 대부분의 주주에게 통지하지 않은 경우가 아니라는 것을 보일 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "소외 한광도가 적법하게 소집통지하여 개최되었다는 사실을 인정한 다음" -/
  f1 : w.held = some true
  /-- [s9] 원문: "이 사건 임시주주총회가 이사회의 결의없이 소집된 것이기는 하지만" -/
  f2 : w.boardDecided = some false
  /-- [s12] 원문: "피고 회사에는 대표이사 유고시에 전무이사가 그 직무를 대행한다는 정관의 규정이 있고, 위 총회 소집당시에 대표이사가 유고였으므로" -/
  f3 : w.convenor = some .authorized

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.held ≠ some false ∧ ¬ (w.convenor = some .noAuthority ∧ w.boardDecided = some false) := by
  simp [hf.f1, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    held := some true
    boardDecided := some false
    convenor := some .authorized }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 79다1264-2 — hold-out(사후 검증)

법원의 결론: 결의에 하자(취소·부존재·무효 사유)가 있다
[s15] 원문: "이사회의 결정이 없었다는 사정은 취소사유가 됨에 불과하다고 할 것이므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 임시주주총회가 이사회의 결의없이 소집된 것이기는 하지만" -/
  f1 : w.boardDecided = some false

theorem holding (w : World) (hf : Findings w) : CancelGround w := by
  exact Or.inl (Or.inl hf.f1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    boardDecided := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C79Da1264
