import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1986-12-09 선고 86누74 (납세의무자지정통치등처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-12-09_86누74.md` (sha256 `259430a6aaba60ae…`).
문장 대장: `docs/nts39/ledger/86누74.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C86Nu74

namespace I1

/-!
## 쟁점 86누74-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s13] 원문: "원고들이 위 회사의 과점주주였음을 전제로 한 이 사건 부과처분 및 원고 이덕숙에 대하여 납세담보요구에 불응하여 행하였다고 하는 이 사건 압류처분이 위법하다고 판단하였는바, 기록에 비추어 볼때 원심의 이러한 사실인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "형식적으로 회사주주 명부상으로만 원고들을 포함하는 아들, 딸, 사위, 외손자, 동생등의 이름을 빌어 주주명의를 등재하였을 뿐이고" -/
  f1 : w.role = .shareholder
  /-- [s13] 원문: "형식적으로 회사주주 명부상으로만 원고들을 포함하는 아들, 딸, 사위, 외손자, 동생등의 이름을 빌어 주주명의를 등재하였을 뿐이고" -/
  f2 : ∀ h, h ∈ w.holders → h.rel = .self → ∃ e, h.status = .entered e
  /-- [s13] 원문: "소외 이복례는 자신의 단독출자로 소외 영동개발주식회사를 설립한 이래 수차에 걸쳐 증자하여 운영하여 오면서도" -/
  f3 : ∀ h, h ∈ w.holders → h.rel = .self → ∀ e, h.status = .entered e → e.otherFunded = some true
  /-- [s13] 원문: "이름을 빌어 주주명의를 등재하였을 뿐이고, 실제로는 원고들은 주금을 납입하거나 회사운영에 관여하는등 주주로서의 권한을 행사한 사실이 없었고" -/
  f4 : ∀ h, h ∈ w.holders → h.rel = .self → ∀ e, h.status = .entered e → e.acquired = some false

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
    holders := [{ rel := .self, bp := 0, status := .entered { acquired := some false, otherFunded := some true } }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C86Nu74
