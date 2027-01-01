import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2009-03-26 선고 2009두416 (재직기간합산불승인처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2009-03-26_2009두416.md` (sha256 `5bb6c643ae15952c…`).
원심: 서울고등법원 2008-12-10 선고 2008누19484, precedent-kr `일반행정/하급심/서울고등법원_2008-12-10_2008누19484.md` (sha256 `1352c0986cc4f7e1…`).
제1심: 서울행정법원 2008-06-24 선고 2007구합44856, precedent-kr `일반행정/하급심/서울행정법원_2008-06-24_2007구합44856.md` (sha256 `65b5ec7fa104cee4…`).
문장 대장: `docs/opens65/ledger/2009두416.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2009Du416

namespace I1

/-!
## 쟁점 2009두416-1 — 보정용

법원의 결론: 문제된 기간 전부를 재직기간에 합산·산입할 수는 없다
[s10] 원문: "원심의 위와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: renewal_refusal_annulled, term_expiry
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "공무원연금법 제23조 제1항에 정한 재직기간에 산입할 수 없다고 판단하였다" -/
  f1 : w.service = some .own
  /-- [s9] 원문: "1994. 9. 1. ○○대학교의 기간제 조교수로 임용된 후 1998. 8. 31. 임용기간 만료" -/
  f2 : w.termEndedOn = some 19980831
  /-- [s9] 원문: "2005. 3. 3. 자로 재임용됨으로써" -/
  f3 : w.rehiredOn = some 20050303
  /-- [s9] 원문: "임용기간 만료로 대학교원으로서의 신분을 상실하였던 기간(재임용탈락기간)" -/
  f4 : ∃ f, w.periodFrom = some f ∧ 19980831 ≤ f
  /-- [s9] 원문: "임용기간 만료로 대학교원으로서의 신분을 상실하였던 기간(재임용탈락기간)" -/
  f5 : ∃ t, w.periodTo = some t ∧ t ≤ 20050303

theorem holding (w : World) (hf : Findings w) : ¬ w.termSpecial → ¬ Counted w := by
  intro hsp h
  simp only [Counted, hf.f1] at h
  obtain ⟨f, hf1, hf2⟩ := hf.f4
  obtain ⟨t, ht1, ht2⟩ := hf.f5
  exact h.1 (Or.inr (Or.inr (Or.inr ⟨f, t, _, _, hf1, ht1, Or.inr ⟨hf.f2, hsp⟩, hf.f3, hf2, ht2⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    service := some .own
    termEndedOn := some 19980831
    rehiredOn := some 20050303
    periodFrom := some 19980831
    periodTo := some 20050303 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C2009Du416
