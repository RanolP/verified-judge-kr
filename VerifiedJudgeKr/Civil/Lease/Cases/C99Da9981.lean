import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1999-05-25 선고 99다9981 (건물명도)

원문: precedent-kr `민사/대법원/대법원_1999-05-25_99다9981.md` (sha256 `7b0d862a2487bc6c…`).
문장 대장: `docs/lease3/ledger/99다9981.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C99Da9981

namespace I1

/-!
## 쟁점 99다9981-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s9] 원문: "익일인 1996. 8. 28. 00:00시부터 대항력이 있어 그 후 1996. 8. 28. 자로 주간에 경료된 이 사건 저당권에 기한 경낙인인 원고에게 대항할 수 있다고 할 것이므로"

**미증명** (no_facts): OppRequisites w에는 인도일(delivered)과 주거용 건물(Housing)이 필요하다. 판결문에는 임차(1996. 8. 16.)와 전입신고(1996. 8. 27.)만 있고, 임차인이 주택을 인도받은 날을 말하는 구절이 없다. 목적물도 '이 사건 부동산'으로만 적혀 있어 주택인지 말하는 구절이 없다. '1996. 8. 28. 00:00시부터 대항력이 있어'는 결론이어서 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고 선정자 소외인이 1996. 8. 16. 이 사건 부동산을 보증금 51,000,000원에 임차하여" -/
  f1 : w.leased = true
  /-- [s9] 원문: "이 사건 부동산을 보증금 51,000,000원에 임차하여" -/
  f2 : w.deposit = some 51000000
  /-- [s9] 원문: "1996. 8. 27. 주민등록상 전입신고를 마쳤으므로" -/
  f3 : w.registered = some 19960827
  /-- [s9] 원문: "이 사건 저당권에 기한 경낙인인 원고" -/
  f4 : w.rival = .auctionBuyer
  /-- [s9] 원문: "1996. 8. 28. 자로 주간에 경료된 이 사건 저당권" -/
  f5 : w.seniorDate = some 19960828

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : refDate w = some 19960828 ∧ ∃ y : Nat, w.registered = some y ∧ y < 19960828 := by
  exact ⟨by simp [refDate, hf.f4, hf.f5], 19960827, hf.f3, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 51000000
    registered := some 19960827
    rival := .auctionBuyer
    seniorDate := some 19960828 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C99Da9981
