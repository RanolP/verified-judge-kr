import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1990-03-27 선고 90다카315 (건물명도등)

원문: precedent-kr `민사/대법원/대법원_1990-03-27_90다카315_322_339.md` (sha256 `28fe48ae17fb4fa9…`).
문장 대장: `docs/lease3/ledger/90다카315.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C90DaKa315

namespace I1

/-!
## 쟁점 90다카315-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s8] 원문: "우선변제권 있는 소액임차인에 해당함에도 불구하고 임의경매절차에서 배당요구를 하지 아니하여 근저당권자인 원고가 피고들이 배당받아야 할 임차보증금 상당의 금원까지 배당받았다면"

**미증명** (no_facts): SmallRequisites w에는 SmallTenant w(담보물권 취득일 1985. 6. 7.의 시행령 구간에서 지역 구분별 상한: 서울·직할시 300만 원, 기타 200만 원)와 SmallTiming w가 필요하다. 보증금은 250만 원인데 주택 소재지를 말하는 구절이 없어 지역 구분(LocIs)을 정할 수 없다. 경매신청 등기일(auctionReg)과 인도일을 특정한 구절도 없고, 1989. 12. 30. 전 담보물권자에 대해 경매신청 등기 전 대항요건이 필요 없다는 판단(oldLawUntimed) 구절도 없다. 대법원이 실제로 다룬 배당요구 없는 소액임차인의 부당이득반환청구는 규칙 밖이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "1은 위 근저당권설정 이후 경락대금완납전인 1986.8.19. 위 소외인으로부터 이 사건 주택 중의 일부를 임차보증금 2,500,000원에 임차하여" -/
  f1 : w.leased = true
  /-- [s7] 원문: "주거용 건물로서 소외인 소유였던 이 사건 주택" -/
  f2 : w.premises = .dwelling
  /-- [s7] 원문: "소외인 소유였던 이 사건 주택" -/
  f3 : w.lessor = .owner
  /-- [s7] 원문: "이 사건 주택 중의 일부를 임차보증금 2,500,000원에 임차하여" -/
  f4 : w.deposit = some 2500000
  /-- [s7] 원문: "1986.8.19. 위 소외인으로부터 이 사건 주택 중의 일부를 임차보증금 2,500,000원에 임차하여 이를 인도받아 입주한 다음 같은 해 9.5. 전입신고를 마쳤고" -/
  f5 : w.registered = some 19860905
  /-- [s7] 원문: "원고가 1번 근저당권자로서" -/
  f6 : w.rival = .secured
  /-- [s7] 원문: "1985.6.7. 원고(반소피고, 이하 원고라고 한다) 명의의 근저당권설정등기가 경료되고" -/
  f7 : w.rivalDate = some 19850607

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 2500000
    registered := some 19860905
    rival := .secured
    rivalDate := some 19850607 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C90DaKa315
