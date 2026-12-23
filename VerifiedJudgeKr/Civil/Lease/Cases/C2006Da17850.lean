import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2009-01-30 선고 2006다17850 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2009-01-30_2006다17850.md` (sha256 `414c7c33fc6baa24…`).
문장 대장: `docs/lease3/ledger/2006다17850.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2006Da17850

namespace I1

/-!
## 쟁점 2006다17850-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s12] 원문: "피고들은 원고에 대하여 우선변제권을 주장할 수 있다고 판단하였는바, 이러한 원심의 판단에는 임차인의 우선변제권 구비요건으로서의 주민등록에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고 1은 1996. 12. 27. 소외 1로부터 위 아파트 403호를 임차하여" -/
  f1 : w.leased = true
  /-- [s10] 원문: "위 아파트 403호를 임차하여" -/
  f2 : w.premises = .dwelling
  /-- [s10] 원문: "미등기 상태인 문경시 흥덕동" -/
  f3 : w.site = some .other
  /-- [s10] 원문: "피고 1은 1996. 12. 27. 소외 1로부터 위 아파트 403호를 임차하여 1997. 2. 17. 주민등록 전입신고를 하면서" -/
  f4 : w.registered = some 19970217
  /-- [s10] 원문: "같은 날 파산자 주식회사 명의로 근저당권설정등기가 경료된 사실" -/
  f5 : w.rival = .secured
  /-- [s10] 원문: "1997. 4. 17. 위 아파트의 각 전유부분에 관하여 소유권보존등기가 경료되었고, 같은 날 파산자 주식회사 명의로 근저당권설정등기가 경료된 사실" -/
  f6 : w.rivalDate = some 19970417

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "피고들의 주민등록이 주택임대차보호법 제3조 제1항의 요건을 구비하게 된 시점은 각 특수주소변경신청을 통하여 해당 주택의 호수가 등재된 일자를 기준으로 해야 할 것이고" -/
  a1 : ∀ d : Nat, d < 19990311 → ¬ w.regPublic d

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : PriDefeated w := by
  exact Or.inr (Or.inr (Or.inl ⟨19970417, hf.f6, fun d hd => ha.a1 d (by omega)⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    site := some .other
    registered := some 19970217
    rival := .secured
    rivalDate := some 19970417
    regPublic := fun d => 19990311 ≤ d }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2006다17850-2 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s12] 원문: "피고들은 원고에 대하여 우선변제권을 주장할 수 있다고 판단하였는바, 이러한 원심의 판단에는 임차인의 우선변제권 구비요건으로서의 주민등록에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고 2는 1996. 12. 20. 소외 1로부터 위 아파트 404호를 임차하여" -/
  f1 : w.leased = true
  /-- [s10] 원문: "위 아파트 404호를 임차하여" -/
  f2 : w.premises = .dwelling
  /-- [s10] 원문: "미등기 상태인 문경시 흥덕동" -/
  f3 : w.site = some .other
  /-- [s10] 원문: "피고 2는 1996. 12. 20. 소외 1로부터 위 아파트 404호를 임차하여 1997. 1. 16. 주민등록 전입신고를 하면서" -/
  f4 : w.registered = some 19970116
  /-- [s10] 원문: "같은 날 파산자 주식회사 명의로 근저당권설정등기가 경료된 사실" -/
  f5 : w.rival = .secured
  /-- [s10] 원문: "1997. 4. 17. 위 아파트의 각 전유부분에 관하여 소유권보존등기가 경료되었고, 같은 날 파산자 주식회사 명의로 근저당권설정등기가 경료된 사실" -/
  f6 : w.rivalDate = some 19970417

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "피고들의 주민등록이 주택임대차보호법 제3조 제1항의 요건을 구비하게 된 시점은 각 특수주소변경신청을 통하여 해당 주택의 호수가 등재된 일자를 기준으로 해야 할 것이고" -/
  a1 : ∀ d : Nat, d < 19970418 → ¬ w.regPublic d

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : PriDefeated w := by
  exact Or.inr (Or.inr (Or.inl ⟨19970417, hf.f6, fun d hd => ha.a1 d (by omega)⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    site := some .other
    registered := some 19970116
    rival := .secured
    rivalDate := some 19970417
    regPublic := fun d => 19970418 ≤ d }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2006다17850-3 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s12] 원문: "피고들은 원고에 대하여 우선변제권을 주장할 수 있다고 판단하였는바, 이러한 원심의 판단에는 임차인의 우선변제권 구비요건으로서의 주민등록에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고 3은 1996. 3. 6. 소외 1로부터 미등기 상태인 문경시 흥덕동 (지번 1, 2 생략) 양지상 철근콘크리트조 슁글지붕 5층 아파트 501호를 임차하여" -/
  f1 : w.leased = true
  /-- [s10] 원문: "철근콘크리트조 슁글지붕 5층 아파트 501호" -/
  f2 : w.premises = .dwelling
  /-- [s10] 원문: "미등기 상태인 문경시 흥덕동" -/
  f3 : w.site = some .other
  /-- [s10] 원문: "임차하여 1996. 3. 25. 문경시 흥덕동사무소에 주민등록 전입신고를 하면서" -/
  f4 : w.registered = some 19960325
  /-- [s10] 원문: "같은 날 파산자 주식회사 명의로 근저당권설정등기가 경료된 사실" -/
  f5 : w.rival = .secured
  /-- [s10] 원문: "1997. 4. 17. 위 아파트의 각 전유부분에 관하여 소유권보존등기가 경료되었고, 같은 날 파산자 주식회사 명의로 근저당권설정등기가 경료된 사실" -/
  f6 : w.rivalDate = some 19970417

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "피고들의 주민등록이 주택임대차보호법 제3조 제1항의 요건을 구비하게 된 시점은 각 특수주소변경신청을 통하여 해당 주택의 호수가 등재된 일자를 기준으로 해야 할 것이고" -/
  a1 : ∀ d : Nat, d < 19970516 → ¬ w.regPublic d

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : PriDefeated w := by
  exact Or.inr (Or.inr (Or.inl ⟨19970417, hf.f6, fun d hd => ha.a1 d (by omega)⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    site := some .other
    registered := some 19960325
    rival := .secured
    rivalDate := some 19970417
    regPublic := fun d => 19970516 ≤ d }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.Lease.Cases.C2006Da17850
