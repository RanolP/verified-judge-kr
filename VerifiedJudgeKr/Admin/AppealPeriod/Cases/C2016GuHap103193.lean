import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대전지방법원 None 선고 2016구합103193 (부당이득금징수결정처분취소)

원문: precedent-kr `일반행정/하급심/대전지방법원_0000-00-00_2016구합103193.md` (sha256 `2b996c993b4241a9…`).
문장 대장: `docs/admappeal27/ledger/2016구합103193.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C2016GuHap103193

namespace I1

/-!
## 쟁점 2016구합103193-1 — hold-out(사후 검증)

법원의 결론: 심판청구가 청구기간을 지나 부적법하다
[s34] 원문: "이 사건 재심사 청구는 이 사건 결정이 있었던 날부터 180일이 지난 후에 제기되어 부적법하다"

**미증명** (other): 순환: 처분이 있은 날(2014. 1. 23.)은 공시송달이 적법하다는 다툰 점(쟁점 -2)의 결론에 기댄다. 정당한 사유가 없다는 판단도 다툰 점이어서 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "2016. 2. 12. 고용노동부 산업재해보상보험재심사위원회에 재심사 청구(이하 ‘이 사건 재심사 청구’라 한다)를 하면서" -/
  f1 : w.filed = some 20160212
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.actedMonths = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ f, FiledOn w f ∧ (w.acted = some 20140123 → PastActed w f) := by
  exact ⟨20160212, Or.inl hf.f1, fun h => ⟨20140123, h, Or.inl ⟨hf.f2, not_within_of w (by decide)⟩⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 20160212 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2016구합103193-2 — hold-out(사후 검증)

법원의 결론: 송달(도달)되어 효력이 있다
[s29] 원문: "피고가 이 사건 결정을 공시송달한 것은 민사소송법에 따라 적법하다고 할 것이다"

**미증명** (other): 순환: 공시송달이 적법한지가 쟁점이고 법원의 결론은 '원고의 주소 등을 알 수 없었으므로' 적법하다는 것이다. w.addressUnknown을 받으면 다툰 점의 결론을 전제로 받는 것이 된다. 또 이 공시송달의 근거는 행정심판법이 준용하는 민사소송법이어서 행정절차법 제14조의 요건을 쓰는 규칙과 근거 조문이 다르다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "2014. 1. 8. 이 사건 결정을 공시송달하였다" -/
  f1 : w.delivery = some .publicNotice
  /-- [s8] 원문: "2014. 1. 8. 이 사건 결정을 공시송달하였다" -/
  f2 : w.noticeOn = some 20140108
  /-- [s8] 원문: "등기우편으로 발송하였으나" -/
  f3 : w.registered = some true
  /-- [s8] 원문: "주소지 불분명 등의 사유로 반송되었고" -/
  f4 : w.returned = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delivery := some .publicNotice
    noticeOn := some 20140108
    registered := some true
    returned := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.AppealPeriod.Cases.C2016GuHap103193
