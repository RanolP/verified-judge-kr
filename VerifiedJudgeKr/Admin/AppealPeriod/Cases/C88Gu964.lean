import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 부산고등법원 1990-05-04 선고 88구964 (운송사업계획변경인가처분취소청구사건)

원문: precedent-kr `일반행정/하급심/부산고등법원_1990-05-04_88구964.md` (sha256 `585b7f59bd1f96cf…`).
문장 대장: `docs/admappeal27/ledger/88구964.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C88Gu964

namespace I1

/-!
## 쟁점 88구964-1 — hold-out(사후 검증)

법원의 결론: 심판청구가 청구기간 안에 있었다(또는 기간이 지나지 않았다)
[s16] 원문: "원고들이 이 사건 인가처분이 있음을 안 날로부터 60일 내에 행정심판청구를 제기한 이상 이 사건 소는 소정의 전심절차를 경유한 적합한 소라고 할 것이므로"

**미증명** (other): 순환: 180일이 지난 데 정당한 사유가 있는지가 다툰 점이고, 규칙으로 정당한 사유를 끌어내려면 기간 안에 청구할 수 있었던 특별한 사정이 없다는 평가(¬ w.couldFile)를 전제로 받아야 하는데 그것이 곧 법원의 결론이다. 안 날의 구체적 날짜도 적혀 있지 않다(1988. 2. 12. 운행개시에 즈음한 홍보물을 보고 알았다고만 했다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "1988.4.11. 교통부장관에 대하여 행정심판을 청구하였으나" -/
  f1 : w.filed = some 19880411
  /-- [s12] 원문: "이 사건 인가처분이 1987.5.20. 있었음은 앞서 본 바와 같으므로" -/
  f2 : w.acted = some 19870520
  /-- [s12] 원문: "원고들은 이 사건 인가처분에 대하여 이해관계 있는 제3자의 자격으로" -/
  f3 : w.thirdParty = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.actedMonths = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ f, w.filed = some f ∧ PastActed w f ∧ (¬ w.couldFile → ActedOk w f) := by
  exact ⟨19880411, hf.f1, ⟨19870520, hf.f2, Or.inl ⟨hf.f4, not_within_of w (by decide)⟩⟩, fun h => Or.inr (Or.inr ⟨hf.f3, h⟩)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 19880411
    acted := some 19870520
    thirdParty := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C88Gu964
