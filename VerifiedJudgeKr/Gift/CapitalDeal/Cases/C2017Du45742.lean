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

**미증명** (rule_gap): 쟁점은 수혜법인·특수관계법인 지분이 겹치면 자기증여로서 제외되는지, 시행령의 계산방법이 위헌·위법인지다. 증여자가 별개의 법적 주체라는 법리에서 결론이 바로 나와 원자 사실에서 끌어낼 요건이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "구 상증세법 제45조의3 제1항에 따른 이익을 증여받았다고 보아" -/
  f1 : w.basis = some .relatedSales

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .relatedSales }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2017Du45742
