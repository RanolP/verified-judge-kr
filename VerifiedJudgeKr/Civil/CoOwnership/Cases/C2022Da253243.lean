import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2022-11-17 선고 2022다253243 (건물인도)

원문: precedent-kr `민사/대법원/대법원_2022-11-17_2022다253243.md` (sha256 `0eda740b83a3d6da…`).
문장 대장: `docs/coown265/ledger/2022다253243.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2022Da253243

namespace I1

/-!
## 쟁점 2022다253243-1 — 보정용

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s29] 원문: "소수 지분권자인 피고는 원고에게 이 사건 건물을 인도할 의무가 있다"

**미증명** (no_facts): 피고가 이 사건 건물을 점유한다고 인정한 구절이 없다(s21~s24는 지분과 주지 해임만 말한다). 피고의 사용을 정한 종전 협의가 없었다는 인정도 없다. 점유가 있으면 과반수 지분권자의 인도청구 요건이 선다는 것만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "원고가 이 사건 대지 전부와 이 사건 건물 중 20/21 지분을 소유하고 있고" -/
  f1 : w.claimantCoOwner = some true
  /-- [s21] 원문: "원고가 이 사건 대지 전부와 이 사건 건물 중 20/21 지분을 소유하고 있고" -/
  f2 : w.claimantShare = some (.frac 20 21)
  /-- [s21] 원문: "피고가 이 사건 건물 중 1/21 지분을 소유하고 있다" -/
  f3 : w.party = some .coOwner
  /-- [s21] 원문: "피고가 이 사건 건물 중 1/21 지분을 소유하고 있다" -/
  f4 : w.backingShare = some (.frac 1 21)

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.exclusive = some true → MajorityDemand w := by
  exact fun he => ⟨hf.f1, Or.inl hf.f3, ⟨_, hf.f2, by simp [Holding.Majority, Share.Majority]⟩, ⟨_, hf.f4, by simp [Holding.Minority, Share.Minority]⟩, he⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    claimantShare := some (.frac 20 21)
    party := some .coOwner
    backingShare := some (.frac 1 21) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2022Da253243
