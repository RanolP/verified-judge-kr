import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1983-04-26 선고 83다카116 (건물명도)

원문: precedent-kr `민사/대법원/대법원_1983-04-26_83다카116.md` (sha256 `aa7ab1e1d7d128dd…`).
문장 대장: `docs/lease3/ledger/83다카116.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C83DaKa116

namespace I1

/-!
## 쟁점 83다카116-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s16] 원문: "그 임대차로서 원고에게 대항할 수 없음은 위에서 본 바와 같으니"

이 판결이 스스로 세운 법리로 증명함: attachment_before_lease
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "피고는 전소유자인 소외 신춘신으로부터 위 건물을 임차하여 점유하고 있으나" -/
  f1 : w.leased = true
  /-- [s10] 원문: "그 소유자이던 소외 신춘신으로부터 이를 임차보증금 5,000,000원 기간 30개월로 정하여 임차하고" -/
  f2 : w.lessor = .owner
  /-- [s10] 원문: "임차보증금 5,000,000원" -/
  f3 : w.deposit = some 5000000
  /-- [s10] 원문: "1981.4.16 그 소유자이던 소외 신춘신으로부터 이를 임차보증금 5,000,000원 기간 30개월로 정하여 임차하고 같은해 5.2 주민등록전입신고를 마치고" -/
  f4 : w.registered = some 19810502
  /-- [s10] 원문: "강제경매에서 경락취득한 원고" -/
  f5 : w.rival = .auctionBuyer
  /-- [s11] 원문: "1981.2.20 부산지방법원으로부터 위 건물에 관하여 가압류 결정을 받아 다음날 그 등기까지 마친 후에 다시 제소를 하여 승소 확정판결을 받아 그 채무 명의에 기한 강제 경매신청을 하여 원고가 이를 경락받았던 것이므로 피고는 위 임대차관계를 들어 원고에게 대항할 수 없다는 주장에 대하여는 원심판시 갑 제1,2호증의 각 기재에 의하여 위 원고(원심판시 피고는 원고의 오기로 보인다)주장의 가압류등기사실이 인정되기는 하나" -/
  f6 : w.seniorDate = some 19810221

theorem holding (w : World) (hf : Findings w) : ¬ Opposable w := by
  refine not_opposable_of_not_effective w 19810221 ?_ (not_effective_of_registered_late w 19810221 19810502 hf.f4 (by decide))
  simp [refDate, hf.f5, hf.f6]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 5000000
    registered := some 19810502
    rival := .auctionBuyer
    seniorDate := some 19810221 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C83DaKa116
