import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2003-09-05 선고 2001다66291 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2003-09-05_2001다66291.md` (sha256 `adf769927eff1157…`).
문장 대장: `docs/lease3/ledger/2001다66291.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2001Da66291

namespace I1

/-!
## 쟁점 2001다66291-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s8] 원문: "이 사건 주택의 대지 부분에 관하여는 원고가 피고들보다 선순위라고 보아야 한다고 판단하였는바, 기록에 비추어 보면 원심의 사실인정 및 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고 1을 대리한 그의 처 소외 4는 1996. 4. 20. 소외 1과 사이에 임차보증금 65,000,000원, 임차기간 1996. 5. 30.부터 1998. 5. 30.까지로 정하여 임차하기로 임대차계약을 체결" -/
  f1 : w.leased = true
  /-- [s8] 원문: "이 사건 주택에 전입신고를 마친 사실" -/
  f2 : w.premises = .dwelling
  /-- [s8] 원문: "이 사건 주택에 관하여 원고 앞으로 근저당권설정등기가 마쳐진 1996. 4. 29." -/
  f3 : w.rival = .secured
  /-- [s8] 원문: "이 사건 주택에 관하여 원고 앞으로 근저당권설정등기가 마쳐진 1996. 4. 29." -/
  f4 : w.rivalDate = some 19960429
  /-- [s8] 원문: "피고 1은 1996. 4. 23., 피고 2는 1996. 4. 26. 각 이 사건 주택에 전입신고를 마치기는 하였지만" -/
  f6 : w.registered = some 19960423
  /-- [s8] 원문: "임차보증금 65,000,000원" -/
  f7 : w.deposit = some 65000000
  /-- [s8] 원문: "소외 1(주택 소유자)" -/
  f8 : w.lessor = .owner

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "피고들은 날짜를 특정할 수는 없지만 적어도 1996. 4. 29. 이후 이 사건 주택을 인도받은 것으로 봄이 상당하므로" -/
  a1 : ∃ x : Nat, w.delivered = some x ∧ 19960429 ≤ x

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Priority w := by
  obtain ⟨x, hx, hle⟩ := ha.a1
  exact not_priority_of_not_effective w 19960429 (Or.inl hf.f3) hf.f4
    (not_effective_of_delivered_late w 19960429 x hx hle)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .secured
    rivalDate := some 19960429
    delivered := some 19960429
    registered := some 19960423
    deposit := some 65000000 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨⟨19960429, rfl, Nat.le_refl _⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2001다66291-2 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s8] 원문: "이 사건 주택의 대지 부분에 관하여는 원고가 피고들보다 선순위라고 보아야 한다고 판단하였는바, 기록에 비추어 보면 원심의 사실인정 및 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고 2는 1996. 4. 19. 소외 1을 대리한 소외 3과 사이에 임차보증금 70,000,000원, 임차기간 1996. 5. 30.부터 1998. 5. 30.까지로 정하여 임차하기로 임대차계약을 체결" -/
  f1 : w.leased = true
  /-- [s8] 원문: "이 사건 주택에 전입신고를 마친 사실" -/
  f2 : w.premises = .dwelling
  /-- [s8] 원문: "이 사건 주택에 관하여 원고 앞으로 근저당권설정등기가 마쳐진 1996. 4. 29." -/
  f3 : w.rival = .secured
  /-- [s8] 원문: "이 사건 주택에 관하여 원고 앞으로 근저당권설정등기가 마쳐진 1996. 4. 29." -/
  f4 : w.rivalDate = some 19960429
  /-- [s8] 원문: "피고 1은 1996. 4. 23., 피고 2는 1996. 4. 26. 각 이 사건 주택에 전입신고를 마치기는 하였지만" -/
  f6 : w.registered = some 19960426
  /-- [s8] 원문: "임차보증금 70,000,000원" -/
  f7 : w.deposit = some 70000000
  /-- [s8] 원문: "소외 1(주택 소유자)" -/
  f8 : w.lessor = .owner

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "피고들은 날짜를 특정할 수는 없지만 적어도 1996. 4. 29. 이후 이 사건 주택을 인도받은 것으로 봄이 상당하므로" -/
  a1 : ∃ x : Nat, w.delivered = some x ∧ 19960429 ≤ x

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Priority w := by
  obtain ⟨x, hx, hle⟩ := ha.a1
  exact not_priority_of_not_effective w 19960429 (Or.inl hf.f3) hf.f4
    (not_effective_of_delivered_late w 19960429 x hx hle)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .secured
    rivalDate := some 19960429
    delivered := some 19960429
    registered := some 19960426
    deposit := some 70000000 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨⟨19960429, rfl, Nat.le_refl _⟩⟩⟩

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2001다66291-3 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s16] 원문: "원고와 피고들 모두의 선순위채권자인 소외 6의 소액보증금 1,000만 원"

**미증명** (no_facts): 판결문은 소외 6을 원고(근저당권자)와 피고들 모두의 선순위채권자인 소액임차인으로 전제하고 그 소액보증금 1,000만 원을 대지와 건물의 경매대가에 어떻게 나누어 부담시킬지만 판단했다. 소외 6의 임대차계약, 인도일, 주민등록일, 주택 소재지, 경매신청 등기일을 말하는 구절이 없어 SmallRequisites의 어느 요건도 끌어낼 수 없다. 법원이 실제로 판단한 안분 방법(민법 제368조 제1항 유추적용, 경매대가의 뜻)은 이 영역 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 주택에 관하여 원고 앞으로 근저당권설정등기가 마쳐진 1996. 4. 29." -/
  f1 : w.rival = .secured
  /-- [s8] 원문: "이 사건 주택에 관하여 원고 앞으로 근저당권설정등기가 마쳐진 1996. 4. 29." -/
  f2 : w.rivalDate = some 19960429

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .secured
    rivalDate := some 19960429 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.Lease.Cases.C2001Da66291
