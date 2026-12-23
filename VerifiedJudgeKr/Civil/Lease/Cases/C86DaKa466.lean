import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1986-07-22 선고 86다카466 (가옥명도)

원문: precedent-kr `민사/대법원/대법원_1986-07-22_86다카466.md` (sha256 `5c1bf30456a1e5f3…`).
문장 대장: `docs/lease3/ledger/86다카466.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C86DaKa466

namespace I1

/-!
## 쟁점 86다카466-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s24] 원문: "그 임차보증금에 기한 대항력 행사에 어떤 장애가 있다할 수 없으므로 결국 원심의 판단조치는 정당하고"

**미증명** (no_facts): 피고들이 임차하고 주민등록을 마친 날은 '원심판결 별표기재의 각 일시'로만 적혀 있고 날짜가 판결문에 없다. 주택을 인도받은 날을 말하는 구절도 없다. 원고의 근저당권(1983.9.9)이 그 경매로 소멸한 최선순위 권리인지 말하는 구절도 없어 기준일(seniorDate)을 옮기지 못했다. 대법원이 실제로 판단한 것(배당요구를 하지 않아도 대항력 행사에 장애가 없다, 대항력과 우선변제권의 선택 행사)은 이 영역의 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고이전의 건물소유자로부터 해당 점유부분을 그 기재의 보증금으로 임차하여" -/
  f1 : w.leased = true
  /-- [s24] 원문: "1983.9.9임차주택에 대하여 근저당권을 취득하였음이 원심인정과 같으므로" -/
  f2 : w.premises = .dwelling
  /-- [s9] 원문: "1985.1.10 이를 경락받아 그 소유권을 취득한 사실" -/
  f3 : w.rival = .auctionBuyer
  /-- [s9] 원문: "1985.1.10 이를 경락받아 그 소유권을 취득한 사실" -/
  f4 : w.rivalDate = some 19850110
  /-- [s9] 원문: "원고이전의 건물소유자로부터" -/
  f5 : w.lessor = .owner

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .auctionBuyer
    rivalDate := some 19850110 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 86다카466-2 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s24] 원문: "피고들에게 위 규정에 따른 우선변제권이 있다할 수 없음이 뚜렷하여"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "원고는 같은법시행 이전인 1983.9.9임차주택에 대하여 근저당권을 취득하였음이 원심인정과 같으므로" -/
  f1 : w.rival = .secured
  /-- [s24] 원문: "원고는 같은법시행 이전인 1983.9.9임차주택에 대하여 근저당권을 취득하였음이 원심인정과 같으므로" -/
  f2 : w.rivalDate = some 19830909

theorem holding (w : World) (hf : Findings w) : ¬ SmallPriority w := by
  exact not_smallPriority_of_not_small w (not_smallTenant_of_pre1984 w 19830909 hf.f1 hf.f2 (by decide))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .secured
    rivalDate := some 19830909 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Lease.Cases.C86DaKa466
