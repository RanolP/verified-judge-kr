import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2022-11-17 선고 2017두45742 (증여세결정처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-11-17_2017두45742.md` (sha256 `3cb8c64813db6832…`).
문장 대장: `docs/gift38/ledger/2017두45742.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2017Du45742

namespace I1

/-!
## 쟁점 2017두45742-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s24] 원문: "원심의 결론은 정당"

이 판결이 스스로 세운 법리로 증명함: corp_not_holder
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "구 상증세법 제45조의3 제1항에 따른 이익을 증여받았다고 보아" -/
  f1 : w.basis = some .relatedSales
  /-- [s10] 원문: "제34조의2(이하 ‘이 사건 시행령규정’이라 한다) 제1항이 정한 지배주주이다" -/
  f2 : w.takerIsHolder = some true

theorem holding (w : World) (hf : Findings w) : NotSelfGift w := by
  exact ⟨Or.inl hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .relatedSales
    takerIsHolder := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2017Du45742
