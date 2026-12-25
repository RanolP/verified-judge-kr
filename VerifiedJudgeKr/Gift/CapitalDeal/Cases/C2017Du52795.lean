import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2022-11-10 선고 2017두52795 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-11-10_2017두52795.md` (sha256 `534582820e3c8a72…`).
문장 대장: `docs/gift38/ledger/2017두52795.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2017Du52795

namespace I1

/-!
## 쟁점 2017두52795-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s26] 원문: "원심의 결론에 자기증여에 관한 법리 등을 오해한 잘못이 없다"

**미증명** (rule_gap): 자기증여 제외 여부와 위헌·과세형평의 법률 쟁점이다. 증여자가 별개의 법적 주체라는 법리에서 결론이 바로 나와 원자 사실에서 끌어낼 요건이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "제45조의3 제1항에 따른 이익을 증여받았다고 보아" -/
  f1 : w.basis = some .relatedSales

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .relatedSales }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2017Du52795
