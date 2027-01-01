import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1986-07-22 선고 86누146 (제2차납세의무자납부고지취소)

원문: precedent-kr `세무/대법원/대법원_1986-07-22_86누146.md` (sha256 `c84d5652b84e3545…`).
문장 대장: `docs/nts39/ledger/86누146.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C86Nu146

namespace I1

/-!
## 쟁점 86누146-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s20] 원문: "원고들중 어느 누구도 다른 유한책임사원과 친족 기타 특수관계에 있는 자들로서 그들의 출자합산액이 출자총액의 100분의 51이 넘어서는 과점주주에 해당한다고 볼 수 없다고 판시하고 있다"

이 판결이 스스로 세운 법리로 증명함: limited_partner_basis
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "원고들은 각 소외 합자회사 동산백화점에 각 20퍼센트씩 출자한 유한책임사원으로서" -/
  f1 : w.role = .limitedPartner
  /-- [s19] 원문: "원고들은 각 소외 합자회사 동산백화점에 각 20퍼센트씩 출자한 유한책임사원으로서 같은 합자회사의 무한책임사원인 소외 유순자와" -/
  f2 : ∃ r₁ r₂ b, w.holders = [{ rel := .self, bp := 2000 }, { rel := .ofPivot .other r₁, bp := 2000 }, { rel := .ofPivot .other r₂, bp := 2000 }, { rel := .other, bp := b, status := .unlimited }]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "유한책임사원들인 원고들 상호간에는 원고 이종태와 원고 김수웅 사이에만 위와 같은 특수관계가 있을 뿐 원고 박종홍과 다른 원고들 사이에는 그러한 특수관계가 없으므로" -/
  a1 : ∀ hs : List Holder, hs.Sublist w.holders → (∀ h, h ∈ hs → h.status = .owned ∧ (h.rel = .self ∨ w.specialRel h)) → hs.length ≤ 2

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Liable39 w := by
  apply not_liable39_of_not_obligor
  refine not_obligor_of_not_majority w (by simp [hf.f1]) ?_
  intro ⟨hs, hsub, _, hall, ht⟩
  obtain ⟨r₁, r₂, b, hh⟩ := hf.f2
  have hp : ∀ h, ¬ PivotOk w h ∨ ∀ r, h.rel ≠ .ofPivot .other r := by
    intro h
    by_cases hr : ∃ r, h.rel = .ofPivot .other r
    · obtain ⟨r, hr⟩ := hr
      refine Or.inl ?_
      rintro ⟨p, q, hq, _, x, hx, hxr, hxs, _⟩
      rw [hr] at hq
      cases hq
      rw [hh] at hx
      simp at hx
      rcases hx with rfl | rfl | rfl | rfl <;> simp at hxr hxs
    · exact Or.inr (fun r h => hr ⟨r, h⟩)
  have hmem : ∀ h, h ∈ hs → (h.status = .owned ∧ (h.rel = .self ∨ w.specialRel h)) ∧ h.bp = 2000 := by
    intro h hm
    have hc := hall h hm
    have hm := hsub.subset hm
    rw [hh] at hm
    simp at hm
    have key : ∀ r, h.rel = .ofPivot .other r → w.specialRel h := by
      intro r hr
      rcases hc.2 with hk | hk | hk
      · rw [hr] at hk; exact hk.elim
      · exact hk.2
      · rcases hp h with hn | hn
        · exact absurd hk hn
        · exact absurd hr (hn r)
    rcases hm with e | e | e | e
    · exact ⟨⟨by rw [e], Or.inl (by rw [e])⟩, by rw [e]⟩
    · exact ⟨⟨by rw [e], Or.inr (key r₁ (by rw [e]))⟩, by rw [e]⟩
    · exact ⟨⟨by rw [e], Or.inr (key r₂ (by rw [e]))⟩, by rw [e]⟩
    · have h1 := hc.1
      rw [e] at h1
      simp [Traced] at h1
  have hlen : hs.length ≤ 2 := ha.a1 hs hsub (fun h hm => (hmem h hm).1)
  have key : ∀ l : List Holder, (∀ h, h ∈ l → h.bp = 2000) → bpSum l = 2000 * l.length := by
    intro l
    induction l with
    | nil => intro _; simp [bpSum]
    | cons a t ih =>
      intro hl
      have h1 := hl a (by simp)
      have h2 := ih (fun h hm => hl h (by simp [hm]))
      simp [bpSum, h1, h2]
      omega
  have hsum := key hs (fun h hm => (hmem h hm).2)
  rcases ht with ⟨_, h⟩ | ⟨_, h⟩ <;> omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .limitedPartner
    holders := [{ rel := .self, bp := 2000 }, { rel := .ofPivot .other (.affinity 1), bp := 2000 }, { rel := .ofPivot .other .spouse, bp := 2000 }, { rel := .other, bp := 1000, status := .unlimited }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩
  · simp [model, World.base]
  · exact ⟨.affinity 1, .spouse, 1000, rfl⟩
  · intro hs hsub hall
    cases hs with
    | nil => simp
    | cons a t =>
      have ho : ∀ h, h ∈ a :: t → h = { rel := .self, bp := 2000 } := by
        intro h hm
        have h1 := hsub.subset hm
        have h2 := hall h hm
        simp [model, World.base] at h1 h2
        rcases h1 with rfl | rfl | rfl | rfl <;> simp at h2
        rfl
      have hc := hsub.count_le { rel := .self, bp := 2000 }
      have he : (a :: t).count { rel := .self, bp := 2000 } = (a :: t).length :=
        List.count_eq_length.mpr (fun b hb => (ho b hb).symm)
      rw [he] at hc
      exact Nat.le_trans hc (by decide)

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C86Nu146
