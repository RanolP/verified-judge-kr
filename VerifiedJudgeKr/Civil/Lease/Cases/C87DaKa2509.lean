import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1988-04-25 선고 87다카2509 (건물명도)

원문: precedent-kr `민사/대법원/대법원_1988-04-25_87다카2509.md` (sha256 `b85d314d6e1f66b2…`).
문장 대장: `docs/lease3/ledger/87다카2509.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C87DaKa2509

namespace I1

/-!
## 쟁점 87다카2509-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s12] 원문: "위 정현도의 전대에 따른 주민등록의 퇴거와 점유의 이전에 불구하고 그 대항력이 전대이후에도 존속되고 있다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: kept_by_sublet
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "임차인인 소외 정현도가 임대인인 소외 현성호의 동의를 얻어 그 주택을 피고에게 판시와 같은 내용으로 전대하여" -/
  f1 : w.leased = true
  /-- [s12] 원문: "판시 주택에 관하여 주택임대차보호법에 의한 대항력을 갖추고 있던 임차인인 소외 정현도" -/
  f2 : w.premises = .dwelling
  /-- [s16] 원문: "근저당권의 실행으로 소유권을 취득하게 된 원고" -/
  f3 : w.rival = .auctionBuyer
  /-- [s12] 원문: "그 주택을 피고에게 판시와 같은 내용으로 전대하여" -/
  f4 : w.viaOther = true
  /-- [s12] 원문: "임대인인 소외 현성호의 동의를 얻어" -/
  f5 : w.viaConsent = true
  /-- [s12] 원문: "전차인인 피고가 위 정현도의 퇴거 이전에 주민등록의 전입신고를 마치고" -/
  f6 : ∃ y l : Nat, w.viaRegistered = some y ∧ w.leftOnSublet = some l ∧ y ≤ l
  /-- [s12] 원문: "주택을 인도받아 점유를 계속해 오고있는 사실을 확정한 다음" -/
  f7 : ∃ x : Nat, w.viaDelivered = some x

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "위 정현도에 대한 임대는그 주택을 적법하게 관리처분할 수 있는 권원에 의하여 한 것이라고 추인하지 못할바 아니므로" -/
  a1 : w.lessorAuthorized
  /-- [s12] 원문: "판시 주택에 관하여 주택임대차보호법에 의한 대항력을 갖추고 있던 임차인인 소외 정현도" -/
  a2 : Perfected w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Perfected w ∧ KeptBySublet w := by
  obtain ⟨y, l, hy, hl, hle⟩ := hf.f6
  exact ⟨ha.a2, hf.f4, hf.f5, hf.f7, y, l, hy, hl, hle⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .auctionBuyer
    delivered := some 19850101
    registered := some 19850101
    viaOther := true
    viaConsent := true
    viaDelivered := some 19860101
    viaRegistered := some 19860101
    leftOnSublet := some 19860102 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, ⟨19860101, 19860102, rfl, rfl, by decide⟩, ⟨_, rfl⟩⟩, ⟨?_, ?_⟩⟩
  · simp [model, World.base]
  · exact ⟨19850101, 19850101, 19850101, rfl, rfl, Nat.le_refl _, Nat.le_refl _⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C87DaKa2509
