import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1987-02-24 선고 86누747 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-02-24_86누747.md` (sha256 `4bc69edba31cddee…`).
문장 대장: `docs/nts39/ledger/86누747.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C86Nu747

namespace I1

/-!
## 쟁점 86누747-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s17] 원문: "원심판결은 사실을 그릇 인정함으로써 판결결과에 영향을 미쳤음이 분명하니 논지는 그 이유가 있다"

**미증명** (court_undetermined): 대법원은 원고 이영원이 형식상 주주라는 원심의 사실인정(담보조 양수, 1980.1.경 양도)이 채증법칙 위배라고 하여 파기환송했을 뿐이다. 진정한 주주라는 판단은 '주식을 인수받고 주주명부에 등재되었다면', '양도한 사실이 인정되지 아니한다면'이라는 조건부이고 과점주주(제2차 납세의무) 해당 여부의 결론은 내지 않았다. 지분율(발행주식총수)과 특수관계인 보유도 인정된 것이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 국세납세의무 성립일인 1982.6.30(1982년도 제1기 부가가치세) 또는 같은해 12.31(1982. 사업년도 법인세및 방위세)" -/
  f1 : w.accrualDate = 19820630 ∨ w.accrualDate = 19821231

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    accrualDate := 19820630 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 86누747-2 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s22] 원문: "국세기본법 제39조 제2호 소정의 과점주주에 해당하지 아니하므로 피고의 위 원고에 대한 이 사건 과세처분은 위법한 것이라 할 것이니"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "그의 처인 원고 이정수 모르게 위 소외 회사의 주주명부에 원고 이정수 명의로 등재하였고" -/
  f1 : w.role = .shareholder
  /-- [s20] 원문: "그의 처인 원고 이정수 모르게 위 소외 회사의 주주명부에 원고 이정수 명의로 등재하였고" -/
  f2 : ∀ h, h ∈ w.holders → h.rel = .self → ∃ e, h.status = .entered e
  /-- [s20] 원문: "원고 이영원은 1973.12.경 소외 이원재로부터 소외 회사의 주식 5,000주를 양도받고 이중 750주를 그의 처인 원고 이정수 모르게 위 소외 회사의 주주명부에 원고 이정수 명의로 등재하였고" -/
  f3 : ∀ h, h ∈ w.holders → h.rel = .self → ∀ e, h.status = .entered e → e.byOther = some true
  /-- [s20] 원문: "위 원고는 이 사건 국세납세의무 성립일까지도 이와 같은 사실을 모르고 있었다는 사실" -/
  f4 : ∀ h, h ∈ w.holders → h.rel = .self → ∀ e, h.status = .entered e → e.known = some false

theorem holding (w : World) (hf : Findings w) : ¬ Liable39 w := by
  apply not_liable39_of_not_obligor
  refine not_obligor_of_not_majority w (by simp [hf.f1]) (not_majority_of_self_not_counted w ?_)
  intro x hx hs
  obtain ⟨e, he⟩ := hf.f2 x hx hs
  exact not_counts_of_name_only w x e he (Or.inl ⟨hf.f3 x hx hs e he, Or.inl (hf.f4 x hx hs e he)⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    holders := [{ rel := .self, bp := 0, status := .entered { byOther := some true, known := some false } }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.SecondaryLiability.Cases.C86Nu747
