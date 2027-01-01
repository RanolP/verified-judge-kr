import VerifiedJudgeKr.Gift.LowHigh.Rules

/-!
# 대법원 1988-01-19 선고 87누513 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-01-19_87누513.md` (sha256 `e248e78d6dcc258d…`).
문장 대장: `docs/gift35/ledger/87누513.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.LowHigh.Cases.C87Nu513

namespace I2

/-!
## 쟁점 87누513-2 — hold-out(사후 검증)

법원의 결론: 과세할 수 없다(처분이 위법하다)
[s25] 원문: "이로써 곧 양도자인 위 이 문수와 양수자인 원고간에 위와 같은 특수관계가 있다고 볼 수는 없는 것이라고 판단한 조처는 정당하고"

이 판결이 스스로 세운 법리로 증명함: principal_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1981.12.31. 법률 제3474호로 개정되기 전의 것) 제34조의2" -/
  f1 : w.article = .ita34_2
  /-- [s24] 원문: "미성년자인 원고를 대리하여 이 사건 주식을 양수한 원고의 부 김영우와 양도자인 위 이 문수와의 사이에" -/
  f2 : w.direction = .lowPurchase
  /-- [s24] 원문: "미성년자인 원고를 대리하여 이 사건 주식을 양수한 원고의 부 김영우와 양도자인 위 이 문수와의 사이에" -/
  f3 : ∃ t, w.grounds = [.viaAgent t]

theorem holding (w : World) (hf : Findings w) : Unlawful w := by
  refine ⟨Or.inl hf.f1, ?_⟩
  obtain ⟨t, ht⟩ := hf.f3
  refine ⟨by simp [ht], ?_⟩
  intro g hg
  simp [ht] at hg
  subst hg
  exact hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    article := .ita34_2
    grounds := [.viaAgent .relative] }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, ⟨.relative, rfl⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.LowHigh.Cases.C87Nu513
