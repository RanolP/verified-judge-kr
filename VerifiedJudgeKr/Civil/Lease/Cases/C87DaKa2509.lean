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

**미증명** (rule_gap): 쟁점은 대항력을 갖춘 임차인이 임대인의 동의를 얻어 전대하고 주민등록을 퇴거한 뒤에도 전차인의 점유와 주민등록으로 원래 임차권의 대항력이 존속하는지다. 임차권의 양도·전대와 간접점유는 이 영역의 규칙에 없다. 또 정현도의 인도일·주민등록일, 근저당권 설정일이 판결문에 날짜로 적혀 있지 않아 본문 요건(OppRequisites)의 기준일 비교도 할 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "임차인인 소외 정현도가 임대인인 소외 현성호의 동의를 얻어 그 주택을 피고에게 판시와 같은 내용으로 전대하여" -/
  f1 : w.leased = true
  /-- [s12] 원문: "판시 주택에 관하여 주택임대차보호법에 의한 대항력을 갖추고 있던 임차인인 소외 정현도" -/
  f2 : w.premises = .dwelling
  /-- [s16] 원문: "근저당권의 실행으로 소유권을 취득하게 된 원고" -/
  f3 : w.rival = .auctionBuyer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "위 정현도에 대한 임대는그 주택을 적법하게 관리처분할 수 있는 권원에 의하여 한 것이라고 추인하지 못할바 아니므로" -/
  a1 : w.lessorAuthorized
  /-- [s12] 원문: "판시 주택에 관하여 주택임대차보호법에 의한 대항력을 갖추고 있던 임차인인 소외 정현도" -/
  a2 : Perfected w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : LeaseCovered w ∧ ¬ NoTitle w := by
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, fun h => h.2 ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .auctionBuyer
    delivered := some 0
    registered := some 0 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩
  · simp [model, World.base]
  · simp [model, World.base]
  · simp [model, World.base]
  · simp [model, World.base]
  · exact ⟨0, 0, 0, rfl, rfl, Nat.le_refl _, Nat.le_refl _⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C87DaKa2509
