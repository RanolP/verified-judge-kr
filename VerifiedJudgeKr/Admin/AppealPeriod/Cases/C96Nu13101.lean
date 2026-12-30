import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1996-12-23 선고 96누13101 (개인택시운송사업면허취소처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1996-12-23_96누13101.md` (sha256 `4725c7ffbbfa41d0…`).
문장 대장: `docs/admappeal27/ledger/96누13101.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C96Nu13101

namespace I1

/-!
## 쟁점 96누13101-1 — 검증용(사후 검증)

법원의 결론: 심판청구가 청구기간을 지나 부적법하다
[s8] 원문: "60일 내에 이 사건 개인택시운송사업면허처분에 대한 행정심판을 청구를 하지 아니하고 그 기간이 경과한 1996. 1. 23.에야"

**미증명** (no_facts): 처분서를 상대방에게 보냈는지, 원고가 처분의 상대방인지 제3자인지를 말하는 구절이 없다. "처분이 있음을 안 날인 1995. 9. 4."(s8)은 어떤 경로로 알았는지를 말하지 않아, 처분서를 보내지 않아 기간이 진행하지 않는 경우(NotRunning)를 배제하지 못한다. 그 경우가 아님을 조건으로 두고 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "그 기간이 경과한 1996. 1. 23.에야 건설교통부장관에게 이 사건 처분의 취소를 구하는 행정심판을 제기한 사실" -/
  f1 : w.filed = some 19960123
  /-- [s8] 원문: "처분이 있음을 안 날인 1995. 9. 4.로부터" -/
  f2 : w.known = some (.actual 19950904)
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.special = none
  /-- [s8] 원문: "이 사건 처분의 취소를 구하는 행정심판을 제기한 사실" -/
  f4 : w.kind = some .revoke

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ NotRunning w → PastPeriod w := by
  intro h1
  have hpast : ∃ f, FiledOn w f ∧ (PastKnown w f ∨ PastActed w f) := by
    refine ⟨19960123, Or.inl hf.f1, Or.inl ⟨19950904, 60, Or.inl ?_, baseDays_60 w hf.f3 (by decide) (by decide), not_within_of w (by decide)⟩⟩
    simp [hf.f2]
  exact ⟨hpast, not_noPeriod_of_revoke w hf.f4, h1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 19960123
    known := some (.actual 19950904)
    special := none
    kind := some .revoke }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C96Nu13101
