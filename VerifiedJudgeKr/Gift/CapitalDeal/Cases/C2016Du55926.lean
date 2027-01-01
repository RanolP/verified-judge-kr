import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2017-03-30 선고 2016두55926 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-03-30_2016두55926.md` (sha256 `22b82c67ed3562f6…`).
문장 대장: `docs/gift38/ledger/2016두55926.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2016Du55926

namespace I1

/-!
## 쟁점 2016두55926-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s14] 원문: "제41조의5 제1항 및 제3항이 정한 적용요건을 충족하지 아니한다는 취지로 판단한 것은 앞에서 본 법리에 기초한 것"

이 판결이 스스로 세운 법리로 증명함: listing_unrelated_new
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "구 상속증여세법 제41조의5 제1항 및 제3항이 정한 적용요건" -/
  f1 : w.basis = some .listing
  /-- [s14] 원문: "제3자 배정 방식에 의한 유상증자 절차에서 최대주주와 관계없이 직접 신주인수대금을 부담하여 이 사건 주식을 인수" -/
  f2 : w.shareOrigin = some .ownFundsDirect

theorem holding (w : World) (hf : Findings w) : ¬ Lawful w := by
  intro h
  exact (h.listingOrigin hf.f1).2 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .listing
    shareOrigin := some .ownFundsDirect }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2016Du55926
