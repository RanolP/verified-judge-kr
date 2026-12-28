import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2014-02-27 선고 2011다42430 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2014-02-27_2011다42430.md` (sha256 `6919ef0e2a873169…`).
문장 대장: `docs/coown265/ledger/2011다42430.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2011Da42430

namespace I1

/-!
## 쟁점 2011다42430-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s18] 원문: "서로 구분소유적 공유관계에 있다고 할 수 없다"

**미증명** (rule_gap): 순환: 규칙에서 구분소유적 공유는 값 필드 specificOwned로만 받는다. 그 성립이 다툰 점이므로 some false를 전제로 받으면 결론을 옮기는 것이다. 위치·면적의 특정과 구조상·이용상 독립성(s8)에서 구분소유적 공유의 성립 여부를 끌어내는 규칙과, 이를 말하는 목표가 없다.
-/

end I1

namespace I2

/-!
## 쟁점 2011다42430-2 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s24] 원문: "원고들의 공유지분에 상당하는 부분을 부당이득으로 반환할 의무가 있다"

**미증명** (other): 순환: UnjustGain에는 청구인이 무상 사용에 동의하지 않았다는 인정(claimantConsented = some false)이 필요한데, 원심은 점포별로 독립해 쓰기로 한 합의가 있다고 보아 청구를 배척했고(s12) 대법원은 무상 사용을 승낙하였다고 보기 어렵다고 판단했다(s23). 동의 여부가 바로 다툰 점이어서 그 판단을 전제로 받지 않는다. 동의를 뺀 나머지 요건(약한 목표 GainElements에 해당)은 옮긴 전제에서 나오지만, 다툰 점을 비켜 가므로 증명으로 세지 않고 partial에 요건만 적었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "소외 3으로부터 그의 공유지분을 양수하거나 전전 양수한 원고들" -/
  f1 : w.claimantCoOwner = some true
  /-- [s11] 원문: "그들로부터 공유지분을 양수한 공유자들이" -/
  f2 : w.party = some .coOwner
  /-- [s11] 원문: "분할도면에 표시된 점포를 각기 독립적으로 점유·사용한 사실" -/
  f3 : w.exclusive = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.claimantCoOwner = some true ∧ w.exclusive = some true ∧ w.party = some .coOwner := by
  exact ⟨hf.f1, hf.f3, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    party := some .coOwner
    exclusive := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CoOwnership.Cases.C2011Da42430
