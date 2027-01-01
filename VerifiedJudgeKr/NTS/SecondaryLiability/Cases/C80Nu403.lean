import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1981-01-13 선고 80누403 (제2차납세의무자지정처분취소)

원문: precedent-kr `세무/대법원/대법원_1981-01-13_80누403.md` (sha256 `a0dc79a40239e5d1…`).
문장 대장: `docs/nts39/ledger/80누403.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C80Nu403

namespace I1

/-!
## 쟁점 80누403-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s12] 원문: "국세기본법 제39조 제2호동법시행령 제20조가 규정하는 과점주주에 해당한다고 볼 수 없다는 취지로 판단하고 있는 바, 기록에 의하면 원심의 위와 같은 각 사실이 적법히 인정되며 그와 같은 사실관계 아래서의 위 원심의 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "주주명부상에 위 회사의 총 발행주식 500주 (1주의 금액 1,000원)중 원고가 50퍼센트인 250주" -/
  f1 : w.role = .shareholder
  /-- [s10] 원문: "주주명부상에 위 회사의 총 발행주식 500주 (1주의 금액 1,000원)중 원고가 50퍼센트인 250주, 원고와 특수관계에 있는 위 소외 구인순이 10퍼센트인 50주를 각 소유하는 것으로 기재되어 있는 사실" -/
  f2 : ∀ h, h ∈ w.holders → h.rel = .self → ∃ e, h.status = .entered e
  /-- [s10] 원문: "소외 미국인 오덴스와 김형애 부부는 원심판시와 같이 1959.11.경 위 중앙기기 주식회사를 설립하여 그 주식 전부를 소유하고" -/
  f3 : ∀ h, h ∈ w.holders → h.rel = .self → ∀ e, h.status = .entered e → e.otherFunded = some true
  /-- [s10] 원문: "위 회사의 주식을 소유한 일이 전혀 없는 사실" -/
  f4 : ∀ h, h ∈ w.holders → h.rel = .self → ∀ e, h.status = .entered e → e.acquired = some false
  /-- [s10] 원문: "위 소외 구인순이 10퍼센트인 50주를 각 소유하는 것으로 기재되어 있는 사실" -/
  f5 : ({ rel := .other, bp := 1000, status := .registered } : Holder) ∈ w.holders
  /-- [s10] 원문: "피고가 원고에게 1979.1.23자 위 중앙기기주식회사의 체납국세 39,357,544원 (갑종근로소득세 30,070,494원, 방위세 5,709,093원, 가산금 3,577,957원)에 대하여 제2차 납세의무자로 지정하는 처분을 한 사실" -/
  f6 : w.noticeDate = 19790123

theorem holding (w : World) (hf : Findings w) : ¬ Liable39 w := by
  apply not_liable39_of_not_obligor
  refine not_obligor_of_not_majority w (by simp [hf.f1]) (not_majority_of_self_not_counted w ?_)
  intro x hx hs
  obtain ⟨e, he⟩ := hf.f2 x hx hs
  exact not_counts_of_name_only w x e he (Or.inr ⟨hf.f3 x hx hs e he, hf.f4 x hx hs e he⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    holders := [{ rel := .self, bp := 5000, status := .entered { acquired := some false, otherFunded := some true } }, { rel := .other, bp := 1000, status := .registered }]
    noticeDate := 19790123 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C80Nu403
