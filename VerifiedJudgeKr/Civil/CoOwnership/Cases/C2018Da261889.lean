import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2021-04-29 선고 2018다261889 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2021-04-29_2018다261889.md` (sha256 `a5e4ce8893eb2e9b…`).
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
[s15] 원문: "원고에게 지급할 의무가 있다고 판단하였다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고가 462/1,000 지분을" -/
  f1 : w.claimantCoOwner = some true
  /-- [s11] 원문: "피고가 273/1,000 지분을" -/
  f2 : w.party = some .coOwner
  /-- [s12] 원문: "망인의 사망 이후부터 위 건물 전부를 단독으로 점유하였다" -/
  f3 : w.exclusive = some true
  /-- [s15] 원문: "건물을 무단으로 점유하였다고 인정한 다음" -/
  f4 : w.claimantConsented = some false
  /-- [s12] 원문: "위 건물 전부를 단독으로 점유하였다" -/
  f5 : w.claimantUsesNone = some true

theorem holding (w : World) (hf : Findings w) : UnjustGain w := by
  exact ⟨hf.f1, hf.f3, hf.f4, Or.inl ⟨hf.f2, hf.f5⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    party := some .coOwner
    exclusive := some true
    claimantConsented := some false
    claimantUsesNone := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2018다261889-2 — 보정용

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s29] 원문: "임대차보증금 자체가 부당이득으로서 반환대상이 된다는 원고의 주장을 배척하고, 그 차임 상당액만을 부당이득 등으로 인정하였다"

**미증명** (rule_gap): 부당이득 반환의 범위가 차임 상당액에 그치고 임대차보증금 자체는 들어가지 않는다는 법리(s28)가 규칙에 없다. ¬ UnjustGain은 부당이득이 아예 없다는 말이어서 이 결론과 다르다.
-/

end I2

end VJK.Civil.CoOwnership.Cases.C2018Da261889
