import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2003-05-16 선고 2003다10940 (건물명도)

원문: precedent-kr `민사/대법원/대법원_2003-05-16_2003다10940.md` (sha256 `5d4f7f90201b71c2…`).
문장 대장: `docs/lease3/ledger/2003다10940.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2003Da10940

namespace I1

/-!
## 쟁점 2003다10940-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s11] 원문: "피고의 주민등록 전입신고가 유효한 공시방법으로서의 효력이 있음을 전제로 임차권의 대항력을 인정한 원심의 판단은 이를 그대로 수긍할 수 없다"

이 판결이 스스로 세운 법리로 증명함: relabeled_registry
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 건물을 임차보증금 4,500만 원, 임차기간 12개월로 정하여 임차하여 입주한 후" -/
  f1 : w.leased = true
  /-- [s8] 원문: "다세대주택 신건영빌라 3동 중 '다'동 내의 이 사건 건물을 임차보증금 4,500만 원, 임차기간 12개월로 정하여 임차하여" -/
  f2 : w.premises = .dwelling
  /-- [s8] 원문: "이 사건 건물을 임차보증금 4,500만 원" -/
  f3 : w.deposit = some 45000000
  /-- [s8] 원문: "1995. 5. 9. "서울 강북구 수유동 472-196(27/3) '다'-302"로 전입신고 한 사실" -/
  f4 : w.registered = some 19950509
  /-- [s8] 원문: "임의경매신청에 의하여 개시된 경매절차에서 원고가 이를 낙찰받고" -/
  f5 : w.rival = .auctionBuyer
  /-- [s8] 원문: "1995. 6. 21. 주식회사 국민은행을 근저당권자, 소외인을 채무자, 채권최고액을 3,600만 원으로 한 근저당권설정등기가 경료되었고, 그 후 주식회사 국민은행이 위 근저당권에 기한 임의경매신청에 의하여 개시된 경매절차에서 원고가 이를 낙찰받고" -/
  f6 : w.seniorDate = some 19950621
  /-- [s8] 원문: "서울 강북구 수유동 472-195, 472-196 '제비(B)동' 제3층 제302호" -/
  f7 : w.site = some .seoul
  /-- [s8] 원문: "1995. 5. 29. 이 사건 건물에 관한 소유권보존등기가 경료되면서 그 표제부에 "서울 강북구 수유동 472-195, 472-196 '제비(B)동' 제3층 제302호"로 등재된 사실" -/
  f8 : w.relabeledOn = some 19950529
  /-- [s8] 원문: "피고는 1998. 10. 12. "서울 강북구 수유동 472-196 '비동' 3층 302호"로 주민등록상의 주소정정신고를 한 사실" -/
  f9 : w.relabelFixedOn = some 19981012

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "원심이 인정한 사정들을 모두 참작한다 하더라도 이 사건 건물의 등기부상의 동·호수 표시인 '제비((B)동 3층 302호'와 불일치한 위 '다동 302호'로 된 피고의 주민등록은 일반 사회통념상 그로써 당해 임대차 건물에 피고가 주소 또는 거소를 가진 자로 등록되어 있는지를 인식할 수 있다고 보이지 아니하므로" -/
  a1 : ¬ w.labelStillClear

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : OppBarred w := by
  exact Or.inr (Or.inr (Or.inr (Or.inr ⟨19950621, by simp [refDate, hf.f5, hf.f6], Or.inr (Or.inr (Or.inl ⟨⟨19950509, 19950529, 19981012, hf.f4, hf.f8, hf.f9, by decide, by decide, by decide⟩, Or.inl ha.a1⟩))⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 45000000
    site := some .seoul
    registered := some 19950509
    rival := .auctionBuyer
    seniorDate := some 19950621
    relabeledOn := some 19950529
    relabelFixedOn := some 19981012 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2003Da10940
