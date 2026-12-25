import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1986-02-11 선고 85누585 (제2차납세의무자지정처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-02-11_85누585.md` (sha256 `44307c27047e9718…`).
문장 대장: `docs/nts39/ledger/85누585.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C85Nu585

namespace I1

/-!
## 쟁점 85누585-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s10] 원문: "원심의 위 사실인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고들은 형식상 소외 동양정밀주식회사의 주주로 등재되어 있지만" -/
  f1 : w.role = .shareholder
  /-- [s9] 원문: "원고들은 형식상 소외 동양정밀주식회사의 주주로 등재되어 있지만" -/
  f2 : ∀ h, h ∈ w.holders → h.rel = .self → h.status = .registered

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고들은 형식상 소외 동양정밀주식회사의 주주로 등재되어 있지만 원고 1을 제외한 같은 원고의 사촌 또는 아들들로서 처음부터 위 회사의 경영에 관여한 바 없고, 원고 1이 대주주 겸 대표이사로서 위 회사를 경영하다가 그의 신병등으로 인한 사업부진으로 1980.10.23경 (이 사건 납세의무 성립일로부터 약 2년전) 사업경영에서 물러나고 그 대신 사업경험이 많은 소외인을 대표이사로 선임하여 회사의 경영을 맡기었다가 그 뒤같은 원고와 위 소외인 사이에 불화가 발생하여 여러차례의 타협을 거쳐 1982.7.14(이 사건 납세의무 성립일로부터 약 3개월전), 위 회사에 관한 원고들의 주식 전부와 그 경영권 그리고 원고들이 역시 과점주주로 되어 있는 소외 한륭물산주식회사의 주식전부 및 그 경영권 일체를 대금 83,773,050원에 양도한 사실을 인정한 다음" -/
  a1 : ∀ h, h ∈ w.holders → h.rel = .self → w.nominal h

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Liable39 w := by
  apply not_liable39_of_not_obligor
  exact not_obligor_of_not_majority w (by simp [hf.f1]) (not_majority_of_no_self w (fun x hx hs => ⟨hf.f2 x hx hs, ha.a1 x hx hs⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    holders := [{ rel := .self, bp := 0, status := .registered }]
    nominal := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C85Nu585
