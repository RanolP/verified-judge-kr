import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2021-04-29 선고 2018다261889 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2021-04-29_2018다261889.md` (sha256 `a5e4ce8893eb2e9b…`).
원심: 서울고등법원 2018-07-06 선고 2016나2032863, precedent-kr `민사/하급심/서울고등법원_2018-07-06_2016나2032863.md` (sha256 `c4172b7e8572a042…`).
문장 대장: `docs/coown265/ledger/2018다261889.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2018Da261889

namespace I1

/-!
## 쟁점 2018다261889-1 — 보정용

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s30] 원문: "원심판결은 위에서 본 법리에 따른 것으로 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고가 462/1,000 지분을" -/
  f1 : w.claimantCoOwner = some true
  /-- [s11] 원문: "피고가 273/1,000 지분을" -/
  f2 : w.party = some .coOwner
  /-- [s12] 원문: "망인의 사망 이후부터 위 건물 전부를 단독으로 점유하였다" -/
  f3 : w.exclusive = some true
  /-- [s12] 원문: "망인의 사망 이후부터 위 건물 전부를 단독으로 점유하였다" -/
  f4 : w.claimantUsesNone = some true
  /-- [원심 서울고등법원 2018-07-06 선고 2016나2032863 · a49] 원문: "원고와 소외 2, 소외 3은 그 밖에 피고가 이 사건 건물을 점유, 사용하거나 타인에게 그 일부를 임대하는 것에 대하여 동의를 한 사실이 없다"
  상급심에서 파기·배척되지 않음: 사실인정을 다투는 상고이유는 받아들여지지 않았고(s32, s33) 상고가 기각되었다. -/
  f5 : w.claimantConsented = some false

theorem holding (w : World) (hf : Findings w) : UnjustGain w := by
  exact ⟨hf.f1, hf.f3, Or.inl hf.f5, Or.inl ⟨hf.f2, hf.f4⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    party := some .coOwner
    exclusive := some true
    claimantUsesNone := some true
    claimantConsented := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2018다261889-2 — 보정용

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s29] 원문: "임대차보증금 자체가 부당이득으로서 반환대상이 된다는 원고의 주장을 배척하고, 그 차임 상당액만을 부당이득 등으로 인정하였다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고가 462/1,000 지분을" -/
  f1 : w.claimantCoOwner = some true
  /-- [s11] 원문: "피고가 273/1,000 지분을" -/
  f2 : w.party = some .coOwner
  /-- [원심 서울고등법원 2018-07-06 선고 2016나2032863 · a89] 원문: "피고가 수취하여 보유한 임대차보증금"
  상급심에서 파기·배척되지 않음: 보증금을 받은 사실은 다투지 않았고, 다툰 것은 보증금 자체가 반환대상인지다(s29). -/
  f3 : w.leasedByParty = some true
  /-- [원심 서울고등법원 2018-07-06 선고 2016나2032863 · a49] 원문: "원고와 소외 2, 소외 3은 그 밖에 피고가 이 사건 건물을 점유, 사용하거나 타인에게 그 일부를 임대하는 것에 대하여 동의를 한 사실이 없다"
  상급심에서 파기·배척되지 않음: 사실인정을 다투는 상고이유는 받아들여지지 않았고(s32, s33) 상고가 기각되었다. 공유자들이 동의한 302호 임대는 여기에 들지 않는다. -/
  f4 : w.leaseConsented = some false
  /-- [s29] 원문: "임대차보증금 자체가 부당이득으로서 반환대상이 된다는 원고의 주장" -/
  f5 : w.moneySought = some .depositShare

theorem holding (w : World) (hf : Findings w) : DepositBarred w := by
  exact ⟨hf.f1, hf.f2, hf.f3, hf.f4, hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    party := some .coOwner
    leasedByParty := some true
    leaseConsented := some false
    moneySought := some .depositShare }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CoOwnership.Cases.C2018Da261889
