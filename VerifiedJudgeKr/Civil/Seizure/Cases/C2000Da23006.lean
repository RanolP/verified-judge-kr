import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2000-10-27 선고 2000다23006 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2000-10-27_2000다23006.md` (sha256 `b354be178db08ada…`).
문장 대장: `docs/seiz246/ledger/2000다23006.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2000Da23006

namespace I1

/-!
## 쟁점 2000다23006-1 — 검증용(사후 검증)

법원의 결론: 압류가 경합되어 전부명령이 무효다
[s9] 원문: "원고가 무효인 이 사건 전부명령의 채권자인 피고에게 위 금원을 지급한 데에 과실이 없다고 할 수는 없을 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "합계 금 516,027,634원에 관하여 채권가압류 또는 압류 및 추심명령을 받아 그 결정이 제3채무자인 원고에게 그 무렵 송달되고, 피고가 같은 해 7월 30일" -/
  f1 : ∀ r, r ∈ w.rivals → (r.kind = .provisional ∨ r.kind = .attachment) ∧ r.timing = some .before
  /-- [s8] 원문: "이 사건 공사대금채권 중 합계 금 516,027,634원에 관하여 채권가압류 또는 압류 및 추심명령" -/
  f2 : (w.rivals.map (fun r => r.amount.getD 0)).sum = 516027634
  /-- [s8] 원문: "채권자인 소외 1, 소외 2, 주식회사 보람상호신용금고, 소외 3 등이" -/
  f3 : w.rivals ≠ []
  /-- [s8] 원문: "이 사건 공사대금채권 중 금 7,500,130,780원에 관하여 채권압류 및 전부명령" -/
  f4 : w.seized = some 7500130780
  /-- [s8] 원문: "같은 해 8월 3일 원고에게 이 사건 전부명령이 송달되었는데" -/
  f5 : w.servedOn = some 19980803
  /-- [s8] 원문: "이미 지급된 금 2,511,433,442원을 공제한 나머지 금 7,600,154,558원" -/
  f6 : w.claimAmount = some 7600154558
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.priority = none
  /-- [s8] 원문: "금 7,500,130,780원에 관하여 채권압류 및 전부명령(이하 '이 사건 전부명령'이라 한다)을 받아" -/
  f8 : w.order = some .transfer
  /-- [s8] 원문: "이 사건 전부명령이 송달됨으로써 압류 또는 가압류된 채권의 총액이 금 8,016,158,414원이 되어" -/
  f9 : ∀ r, r ∈ w.rivals → r.lapse = none

theorem holding (w : World) (hf : Findings w) : OverlapVoid w := by
  have hs : ∀ rs : List Rival, (∀ r, r ∈ rs → r.live w = some true) →
      liveSum w rs = (rs.map (fun r => r.amount.getD 0)).sum := by
    intro rs
    induction rs with
    | nil => intro _; rfl
    | cons r rs ih =>
      intro h
      have h1 := h r (List.mem_cons_self r rs)
      have h2 := ih (fun x hx => h x (List.mem_cons_of_mem r hx))
      simp [liveSum, h1, h2]
  have hl : ∀ r, r ∈ w.rivals → r.live w = some true := by
    intro r hr
    obtain ⟨_, ht⟩ := hf.f1 r hr
    have hp := hf.f9 r hr
    simp [Rival.live, Rival.arrived, Rival.lapsed, ht, hp]
  obtain ⟨r, hr⟩ := List.exists_mem_of_ne_nil _ hf.f3
  refine ⟨hf.f8, by simp [hf.f7], Or.inr ⟨⟨r, hr, hl r hr⟩, ?_, _, _, hf.f6, hf.f4, ?_⟩⟩
  · intro x hx hp
    rcases (hf.f1 x hx).1 with hk | hk <;> simp [Rival.PartTax, hk] at hp
  rw [hs _ hl, hf.f2]
  decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    servedOn := some 19980803
    seized := some 7500130780
    claimAmount := some 7600154558
    rivals := [{ kind := .provisional, amount := some 516027634, timing := some .before }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2000Da23006
