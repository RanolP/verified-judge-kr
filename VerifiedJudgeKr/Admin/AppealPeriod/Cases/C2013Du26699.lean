import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 2014-05-16 선고 2013두26699 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2014-05-16_2013두26699.md` (sha256 `a8f21a42010260df…`).
문장 대장: `docs/admappeal27/ledger/2013두26699.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C2013Du26699

namespace I1

/-!
## 쟁점 2013두26699-1 — hold-out(사후 검증)

법원의 결론: 심판청구가 청구기간 안에 있었다(또는 기간이 지나지 않았다)
[s15] 원문: "그 송달일부터 180일 내에 적법하게 행정심판청구를 하였으므로"

**미증명** (other): 순환: 다툰 점은 2011. 11. 4. 송달된 정정통지서와 2011. 11. 14. 송달된 납부고지서 가운데 어느 것이 처분이어서 언제가 처분이 있은 날인가이다. acted를 20111114로 두면 그 결론을 전제로 받는 것이다. 어느 문서가 처분인지를 정하는 규칙도 없다. 청구기간을 알리지 않았다는 사실도 판결문이 따로 인정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 2012. 5. 7. 중앙토지수용위원회에 개발부담금 984,629,700원의 부과처분의 취소를 구하는 행정심판을 청구하였는데" -/
  f1 : w.filed = some 20120507
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.actedMonths = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.acted = some 20111114 → TimelyActed w := by
  intro h
  exact ⟨20120507, Or.inl hf.f1, Or.inl ⟨20111114, h, Or.inl ⟨hf.f2, within_of w (by decide)⟩⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 20120507 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C2013Du26699
