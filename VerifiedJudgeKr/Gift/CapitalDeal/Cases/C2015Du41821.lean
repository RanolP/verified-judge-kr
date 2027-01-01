import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2018-12-13 선고 2015두41821 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-12-13_2015두41821.md` (sha256 `820fc52d4b10ddc0…`).
문장 대장: `docs/gift38/ledger/2015두41821.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2015Du41821

namespace I1

/-!
## 쟁점 2015두41821-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s11] 원문: "유추적용 요건에 관한 법리를 오해한 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: listing_incorporation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "구 상속증여세법 제41조의3 규정을 적용하거나 유추적용할 수 없다" -/
  f1 : w.basis = some .listing
  /-- [s11] 원문: "발기인의 지위에서 취득한 최초 발행주식" -/
  f2 : w.shareOrigin = some .atIncorporation

theorem holding (w : World) (hf : Findings w) : ¬ Lawful w := by
  intro h
  exact (h.listingOrigin hf.f1).1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .listing
    shareOrigin := some .atIncorporation }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2015Du41821
