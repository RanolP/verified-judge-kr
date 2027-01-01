import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2020-10-29 선고 2017두51174 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2020-10-29_2017두51174.md` (sha256 `09ca6b31105cf25e…`).
문장 대장: `docs/nts81/ledger/2017두51174.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2017Du51174

namespace I1

/-!
## 쟁점 2017두51174-1 — 검증용(사후 검증)

법원의 결론: 그 처분(조사결정)은 위법하다
[s24] 원문: "이 사건 세무조사결과통지 이후 과세전적부심사 청구 또는 그에 대한 결정이 있기 전에 이루어진 것이어서 무효이다"

이 판결이 스스로 세운 법리로 증명함: accusation_scope, wait_void
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "2015. 4. 10." -/
  f1 : w.dispDate = some 20150410
  /-- [s24] 원문: "과세전적부심사 청구 또는 그에 대한 결정이 있기 전에 이루어진 것" -/
  f2 : w.reviewStage = some .beforeClaimOrDecision
  /-- [s25] 원문: "‘조세범 처벌법 위반으로 고발 또는 통고처분하는 경우’에 해당하여" -/
  f3 : w.waitRaised = some [.criminal]
  /-- [s21] 원문: "이를 대표이사인 소외인에게 귀속되는 것으로 각 인정상여처분을 하면서" -/
  f4 : w.dispTax = .withholding
  /-- [s22] 원문: "2010 내지 2013 사업연도 귀속 법인세 및 2010 내지 2013년도 귀속 부가가치세 포탈 혐의로 원고를 서울북부지방검찰청에 고발하였다" -/
  f5 : ∀ x ∈ w.accusedScope, x.1 = .corp ∨ x.1 = .vat

theorem holding (w : World) (hf : Findings w) : WaitDefect w := by
  refine ⟨Or.inl ⟨_, hf.f1, by decide⟩, ⟨_, hf.f2, by decide⟩, fun g hg he => ?_⟩
  rw [hf.f3] at hg
  simp at hg
  subst hg
  obtain ⟨⟨p, _, hp⟩, _⟩ := he
  rw [hf.f4] at hp
  have h := hf.f5 _ hp
  simp at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispTax := .withholding
    dispDate := some 20150410
    reviewStage := some .beforeClaimOrDecision
    waitRaised := some [.criminal] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS81.Cases.C2017Du51174
