import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Rules

/-!
# 대법원 2014-11-27 선고 2012두26852 (종합부동산세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-11-27_2012두26852.md` (sha256 `1853b5f19040e4ff…`).
원심: 서울고등법원 2012-11-02 선고 2012누4670, precedent-kr `세무/하급심/서울고등법원_2012-11-02_2012누4670.md` (sha256 `031fb9d4b7396fc2…`).
문장 대장: `docs/prop107/ledger/2012두26852.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyTaxpayer.Cases.C2012Du26852

namespace I1

/-!
## 쟁점 2012두26852-1 — 보정용

법원의 결론: 지목된 사람이 납세의무자다(파기환송은 그 방향)
[s16] 원문: "납세의무자는 수탁자인 원고로 보아야 함에도"

이 판결이 스스로 세운 법리로 증명함: trust_registered_only, trust_vests_in_trustee
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "2005년도 종합부동산세" -/
  f1 : 20050101 ≤ w.taxDate ∧ w.taxDate ≤ 20051231
  /-- [s11] 원문: "조합원들로부터 금전을 신탁받아 토지와 주택을 취득하거나 부동산을 신탁받아" -/
  f2 : w.holding = some .trustee
  /-- [s11] 원문: "신탁법에 의한 신탁등기가 마쳐지지는 않았던" -/
  f3 : w.trustRegistered = some false
  /-- [원심 서울고등법원 2012-11-02 선고 2012누4670 · a15] 원문: "원고의 전신인 134제일지역주택조합 명의로 소유권이전등기를 경료하였고, 그 후 원고 명의로 소유권변경등기를 경료"
  상급심이 수긍함: [s16] "신탁법에 따른 신탁등기가 마쳐지지 아니한 이 사건 토지와 주택에 관한 종합부동산세의 납세의무자는 수탁자인 원고로 보아야 함에도" -/
  f4 : w.titleRegistered = some true

theorem holding (w : World) (hf : Findings w) : Liable w := by
  exact Or.inl ⟨Or.inl (Nat.le_trans (by decide) hf.f1.1), ActualOwner.trustee hf.f2 (Or.inl hf.f3) hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxDate := 20050601
    holding := some .trustee
    trustRegistered := some false
    titleRegistered := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyTaxpayer.Cases.C2012Du26852
