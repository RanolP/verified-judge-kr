import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2020-08-20 선고 2020다38952 (배당이의ㆍ배당이의)

원문: precedent-kr `민사/대법원/대법원_2020-08-20_2020다38952_38969.md` (sha256 `81fcbc022109b69d…`).
문장 대장: `docs/lease3/ledger/2020다38952.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2020Da38952

namespace I1

/-!
## 쟁점 2020다38952-1 — 검증용(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s12] 원문: "원심의 판단에 상고이유 주장과 같이 필요한 심리를 다하지 아니한 채 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어나거나 판단을 누락하는 등의 잘못이 없다"

**미증명** (no_facts): 판결문에는 피고 2에 관하여 '가장임차인이라는 원고의 주장을 배척'했다는 문장(s11)과 이를 수긍한 문장(s12)뿐이다. PriRequisites w(또는 SmallRequisites w)에 필요한 임대차계약 체결, 목적물, 인도일, 주민등록일, 확정일자, 상대방 권리의 종류와 취득일, 보증금, 경매신청 등기일을 말하는 구절이 전혀 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "피고 2가 가장임차인이라는 원고의 주장을 배척하였다" -/
  a1 : ¬ w.sham

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (ha : Assessments w) : ¬ Sham w := by
  exact fun h => ha.a1 h.2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2020다38952-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s32] 원문: "필요한 심리를 다하지 아니한 채 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어나거나 배당이의 소송의 증명책임 분배 및 가장임차인에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 대법원은 피고 1에게 우선변제권·최우선변제권이 있다고 판단하지 않았다. 원심이 든 사정만으로 2015. 8. 27.자 임대차계약에 기한 권리를 부정한 것은 심리 미진·법리 오해라고 하여 파기환송했고, 그 계약은 권원을 새로 부여받고 대항력·우선변제권을 취득하기 위한 것으로 '볼 여지가 많다'고만 했다(s27). 주민등록일, 확정일자, 근저당권 설정일, 보증금, 경매신청 등기일을 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "피고 1이 같은 부동산에 관하여 2015. 8. 27. 체결한 임대차계약" -/
  f1 : w.leased = true
  /-- [s26] 원문: "피고 1이 이 사건 주택 중 일부에 관하여 체결한" -/
  f2 : w.premises = .dwelling
  /-- [s28] 원문: "피고 1은 판시 선행 경매절차 이후에도 이 사건 주택 중 같은 부분을 계속 점유하여 왔고" -/
  f3 : ∃ x : Nat, w.delivered = some x
  /-- [s22] 원문: "소외 2가 이 사건 부동산에 관하여 원고 앞으로 근저당권을 설정하였다" -/
  f4 : w.rival = .secured

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : LeaseCovered w ∧ ∃ x : Nat, w.delivered = some x := by
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delivered := some 20150827
    rival := .secured }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ⟨20150827, ?_⟩, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Lease.Cases.C2020Da38952
