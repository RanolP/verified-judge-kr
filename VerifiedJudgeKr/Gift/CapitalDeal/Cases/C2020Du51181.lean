import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2023-11-09 선고 2020두51181 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2023-11-09_2020두51181.md` (sha256 `ee9d365dca69b7f2…`).
문장 대장: `docs/gift38/ledger/2020두51181.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2020Du51181

namespace I1

/-!
## 쟁점 2020두51181-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s46] 원문: "원심의 이러한 판단은 정당하고, 상고이유 주장과 같이 구 상증세법 제2조 제3항"

이 판결이 스스로 세운 법리로 증명함: corp_separate
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "제41조의3 제1항에 따른 증여세를 신고하지 않았다고 보아" -/
  f1 : w.basis = some .listing
  /-- [s45] 원문: "원고 1이 (회사명 1 생략)으로부터 취득한 부분에 관한 상장차익" -/
  f2 : w.giverIsCorp = some true
  /-- [s12] 원문: "원고 1이 (회사명 1 생략)의 전체 발행주식 20,000주 중 51%인 10,200주를 보유하고 있었다" -/
  f3 : w.takerIsHolder = some true

theorem holding (w : World) (hf : Findings w) : NotSelfGift w := by
  exact ⟨Or.inr hf.f2, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .listing
    giverIsCorp := some true
    takerIsHolder := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2020두51181-2 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s32] 원문: "이 사건 처분 중 원고 2에 대한 부분은 절차적 위법이 있어 취소되어야 할 것"

**미증명** (vocab_gap): 처분이 취소되는 이유가 세무조사 범위 확대 미통지와 과세전적부심사 기회 누락이라는 절차 위법이다. World에는 과세 절차 사실이 없다. 특수관계 부정 판단은 가정적 판단이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "제41조의3 제1항에 따른 증여세를 신고하지 않았다고 보아" -/
  f1 : w.basis = some .listing

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .listing }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.CapitalDeal.Cases.C2020Du51181
