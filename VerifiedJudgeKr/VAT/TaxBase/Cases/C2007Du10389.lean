import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2009-07-09 선고 2007두10389 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-07-09_2007두10389.md` (sha256 `a521de2e7acbc3c8…`).
원심: 서울고등법원 2007-04-25 선고 2006누12137, precedent-kr `세무/하급심/서울고등법원_2007-04-25_2006누12137.md` (sha256 `04e9104bf90f6f85…`).
문장 대장: `docs/vat29/ledger/2007두10389.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2007Du10389

namespace I7

/-!
## 쟁점 2007두10389-7 — 보정용

법원의 결론: 그 산정 방법은 위법하다
[s31] 원문: "원심의 위와 같은 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [원심 서울고등법원 2007-04-25 선고 2006누12137 · a23] 원문: "1997년부터 1999년까지의 각 법인세 및 부가가치세를 증액경정·고지"
  상급심에서 파기·배척되지 않음: 처분의 대상 기간은 다툼 없는 처분의 경위이고, 협찬품 매출세액은 이 처분의 부가가치세에 가산된 것이다(a174). 대법원은 과세기간을 달리 보지 않았다. -/
  f1 : w.date ≤ 19991231
  /-- [s31] 원문: "피고가 이 사건 협찬품의 가액을 기준으로 그 협찬품 광고게재행위라는 용역의 과세표준을 산정한 것" -/
  f2 : w.basis = .receivedValue

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [원심 서울고등법원 2007-04-25 선고 2006누12137 · a180] 원문: "원고의 협찬품 게재행위와 협찬업체의 협찬품 제공은 서로 대가관계에 있다고 보아야 할 것"
  상급심에서 파기·배척되지 않음: 대가관계를 부인한 원고 주장(a176)은 원심이 배척했고, 대법원은 피고의 상고이유 제8점(시가)만 판단하며 원심의 판단을 정당하다고 했다(s31). 원고의 상고는 기각되었다(s33). -/
  a1 : w.setting = .nonMoneyConsideration

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ MethodAllowed w := by
  unfold MethodAllowed
  rw [ha.a1]
  intro h
  rcases h with h | h | ⟨_, h, _⟩
  · simp [hf.f2] at h
  · simp [hf.f2] at h
  · exact absurd (Nat.le_trans h hf.f1) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    date := 19991231
    basis := .receivedValue
    setting := .nonMoneyConsideration }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I7

end VJK.VAT.TaxBase.Cases.C2007Du10389
