import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 서울고등법원 2009-06-09 선고 2008누20743 (양도소득세감액경정청구거부처분취소)

원문: precedent-kr `세무/하급심/서울고등법원_2009-06-09_2008누20743.md` (sha256 `b3d1d485426287a4…`).
제1심: 서울행정법원 2008-06-27 선고 2006구단9439, precedent-kr `세무/하급심/서울행정법원_2008-06-27_2006구단9439.md` (sha256 `ec9b3e9835f9560c…`).
문장 대장: `docs/pit_onehouse/ledger/2008누20743.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2008Nu20743

namespace I2

/-!
## 쟁점 2008누20743-2 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s32] 원문: "따라서 원고의 (1) 주장은 이유 없다"

**미증명** (rule_gap): 제1심 b10·b11(항소심 s11이 인용)에서 양도일(경매 매각일), 취득일, 배우자의 제3주택, 혼인일을 가져왔다. 다툼은 1세대 3주택 중과세율(60%)의 근거 규정이 위헌인지인데, 규칙에는 중과세율도 위헌 판단도 없다. ¬ OneHouse w는 일반세율(36%)이든 중과세율이든 성립하므로 결론으로 세지 않았고, 어느 특례로도 1주택이 아니라는 것(¬ Single w)까지만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [제1심 서울행정법원 2008-06-27 선고 2006구단9439 · b11] 원문: "2005. 12. 13. 매각이 이루어졌는데"
  상급심이 수긍함: [s11] "처분의 경위에 대하여 설시할 이유는 제1심 판결의 해당란 기재와 같으므로" -/
  f1 : w.transfer = some 20051213
  /-- [s34] 원문: "이 사건 제1주택을 양도한 자이어서" -/
  f2 : w.subject = .house
  /-- [제1심 서울행정법원 2008-06-27 선고 2006구단9439 · b10] 원문: "원고는 2001. 8. 4. 서울 서초구"
  상급심이 수긍함: [s11] "처분의 경위에 대하여 설시할 이유는 제1심 판결의 해당란 기재와 같으므로" -/
  f3 : w.acquired = some 20010804
  /-- [제1심 서울행정법원 2008-06-27 선고 2006구단9439 · b10] 원문: "2003. 6. 4. 용인시 수지구"
  상급심이 수긍함: [s11] "처분의 경위에 대하여 설시할 이유는 제1심 판결의 해당란 기재와 같으므로" -/
  f4 : ∃ h, h ∈ w.others ∧ h.kind = .house ∧ h.owner = .self ∧ h.acquired = some 20030604 ∧ h.disposed = none
  /-- [제1심 서울행정법원 2008-06-27 선고 2006구단9439 · b10] 원문: "(이하 ‘이 사건 제3주택’이라 한다)를 소유한 소외 1(대법원판결의 소외인)과 혼인하고 합가하였다"
  상급심이 수긍함: [s11] "처분의 경위에 대하여 설시할 이유는 제1심 판결의 해당란 기재와 같으므로" -/
  f5 : ∃ h, h ∈ w.others ∧ h.kind = .house ∧ h.owner = .spouse ∧ h.how = .atMarriage ∧ h.acquired = none ∧ h.disposed = none
  /-- [제1심 서울행정법원 2008-06-27 선고 2006구단9439 · b10] 원문: "2005. 2. 4. 서울 강남구 (주소 3 생략)(이하 ‘이 사건 제3주택’이라 한다)를 소유한 소외 1(대법원판결의 소외인)과 혼인하고 합가하였다"
  상급심이 수긍함: [s11] "처분의 경위에 대하여 설시할 이유는 제1심 판결의 해당란 기재와 같으므로" -/
  f6 : w.marriage = some 20050204

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ Single w := by
  obtain ⟨o₁, h₁, hk₁, ho₁, ha₁, hd₁⟩ := hf.f4
  obtain ⟨o₂, h₂, hk₂, ho₂, _, ha₂, hd₂⟩ := hf.f5
  have held : ∀ o : Holding, (∀ a, o.acquired = some a → a ≤ 20051213) → o.disposed = none →
      ∀ t, w.transfer = some t → o.heldAt t := by
    intro o ha hd t ht
    rw [hf.f1] at ht
    cases ht
    unfold Holding.heldAt
    rw [hd]
    cases h : o.acquired with
    | none => exact ⟨trivial, trivial⟩
    | some a => exact ⟨ha a h, trivial⟩
  refine not_single_of_two w o₁ o₂ h₁ h₂
    ⟨Or.inl ho₁, by simp [IsHouse, hk₁], held o₁ (fun a h => by rw [ha₁] at h; cases h; decide) hd₁⟩
    ⟨Or.inr (Or.inl ho₂), by simp [IsHouse, hk₂], held o₂ (fun a h => by rw [ha₂] at h; cases h) hd₂⟩ ?_
  intro e
  rw [e, ho₂] at ho₁
  cases ho₁

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transfer := some 20051213
    subject := .house
    acquired := some 20010804
    others := [{ kind := .house, owner := .self, acquired := some 20030604 }, { kind := .house, owner := .spouse, how := .atMarriage }]
    marriage := some 20050204 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, ⟨_, List.Mem.head _, rfl, rfl, rfl, rfl⟩,
    ⟨_, List.Mem.tail _ (List.Mem.head _), rfl, rfl, rfl, rfl, rfl⟩, rfl⟩

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2008누20743-3 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s36] 원문: "원고의 (2) 주장도 이유 없다"

**미증명** (rule_gap): 제1심 b10·b11(항소심 s11이 인용)에서 양도일(경매 매각일), 취득일, 배우자의 제3주택, 혼인일을 가져왔다. 다툼은 1세대 3주택 중과세율(60%)의 근거 규정이 위헌인지인데, 규칙에는 중과세율도 위헌 판단도 없다. ¬ OneHouse w는 일반세율(36%)이든 중과세율이든 성립하므로 결론으로 세지 않았고, 어느 특례로도 1주택이 아니라는 것(¬ Single w)까지만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [제1심 서울행정법원 2008-06-27 선고 2006구단9439 · b11] 원문: "2005. 12. 13. 매각이 이루어졌는데"
  상급심이 수긍함: [s11] "처분의 경위에 대하여 설시할 이유는 제1심 판결의 해당란 기재와 같으므로" -/
  f1 : w.transfer = some 20051213
  /-- [s34] 원문: "이 사건 제1주택을 양도한 자이어서" -/
  f2 : w.subject = .house
  /-- [제1심 서울행정법원 2008-06-27 선고 2006구단9439 · b10] 원문: "원고는 2001. 8. 4. 서울 서초구"
  상급심이 수긍함: [s11] "처분의 경위에 대하여 설시할 이유는 제1심 판결의 해당란 기재와 같으므로" -/
  f3 : w.acquired = some 20010804
  /-- [제1심 서울행정법원 2008-06-27 선고 2006구단9439 · b10] 원문: "2003. 6. 4. 용인시 수지구"
  상급심이 수긍함: [s11] "처분의 경위에 대하여 설시할 이유는 제1심 판결의 해당란 기재와 같으므로" -/
  f4 : ∃ h, h ∈ w.others ∧ h.kind = .house ∧ h.owner = .self ∧ h.acquired = some 20030604 ∧ h.disposed = none
  /-- [제1심 서울행정법원 2008-06-27 선고 2006구단9439 · b10] 원문: "(이하 ‘이 사건 제3주택’이라 한다)를 소유한 소외 1(대법원판결의 소외인)과 혼인하고 합가하였다"
  상급심이 수긍함: [s11] "처분의 경위에 대하여 설시할 이유는 제1심 판결의 해당란 기재와 같으므로" -/
  f5 : ∃ h, h ∈ w.others ∧ h.kind = .house ∧ h.owner = .spouse ∧ h.how = .atMarriage ∧ h.acquired = none ∧ h.disposed = none
  /-- [제1심 서울행정법원 2008-06-27 선고 2006구단9439 · b10] 원문: "2005. 2. 4. 서울 강남구 (주소 3 생략)(이하 ‘이 사건 제3주택’이라 한다)를 소유한 소외 1(대법원판결의 소외인)과 혼인하고 합가하였다"
  상급심이 수긍함: [s11] "처분의 경위에 대하여 설시할 이유는 제1심 판결의 해당란 기재와 같으므로" -/
  f6 : w.marriage = some 20050204

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ Single w := by
  obtain ⟨o₁, h₁, hk₁, ho₁, ha₁, hd₁⟩ := hf.f4
  obtain ⟨o₂, h₂, hk₂, ho₂, _, ha₂, hd₂⟩ := hf.f5
  have held : ∀ o : Holding, (∀ a, o.acquired = some a → a ≤ 20051213) → o.disposed = none →
      ∀ t, w.transfer = some t → o.heldAt t := by
    intro o ha hd t ht
    rw [hf.f1] at ht
    cases ht
    unfold Holding.heldAt
    rw [hd]
    cases h : o.acquired with
    | none => exact ⟨trivial, trivial⟩
    | some a => exact ⟨ha a h, trivial⟩
  refine not_single_of_two w o₁ o₂ h₁ h₂
    ⟨Or.inl ho₁, by simp [IsHouse, hk₁], held o₁ (fun a h => by rw [ha₁] at h; cases h; decide) hd₁⟩
    ⟨Or.inr (Or.inl ho₂), by simp [IsHouse, hk₂], held o₂ (fun a h => by rw [ha₂] at h; cases h) hd₂⟩ ?_
  intro e
  rw [e, ho₂] at ho₁
  cases ho₁

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transfer := some 20051213
    subject := .house
    acquired := some 20010804
    others := [{ kind := .house, owner := .self, acquired := some 20030604 }, { kind := .house, owner := .spouse, how := .atMarriage }]
    marriage := some 20050204 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, ⟨_, List.Mem.head _, rfl, rfl, rfl, rfl⟩,
    ⟨_, List.Mem.tail _ (List.Mem.head _), rfl, rfl, rfl, rfl, rfl⟩, rfl⟩

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.OneHouse.Cases.C2008Nu20743
