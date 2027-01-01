import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2002-05-10 선고 2002다1796 (건물명도)

원문: precedent-kr `민사/대법원/대법원_2002-05-10_2002다1796.md` (sha256 `bad88f41ab7eb480…`).
문장 대장: `docs/lease3/ledger/2002다1796.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2002Da1796

namespace I1

/-!
## 쟁점 2002다1796-1 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s8] 원문: "피고의 위 주민등록은 위 임대차의 공시방법으로써 유효하다고 봄이 상당하다"

이 판결이 스스로 세운 법리로 증명함: label_as_ledger
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "피고가 임차하기로 하는 임대차계약을 체결하여" -/
  f1 : w.leased = true
  /-- [s7] 원문: "다세대주택 1층 101호(이하 '이 사건 주택'이라 한다)" -/
  f2 : w.premises = .dwelling
  /-- [s7] 원문: "임대차보증금 22,000,000원" -/
  f3 : w.deposit = some 22000000
  /-- [s7] 원문: "이 사건 주택에 입주한 후 1997. 2. 4. '경기도 수원시 권선구 (주소 생략)빌라 4-101'로 주민등록 전입신고를 마친 사실" -/
  f4 : ∃ x : Nat, w.delivered = some x ∧ x ≤ 19970204
  /-- [s7] 원문: "1997. 2. 4. '경기도 수원시 권선구 (주소 생략)빌라 4-101'로 주민등록 전입신고를 마친 사실" -/
  f5 : w.registered = some 19970204
  /-- [s7] 원문: "원고가 이 사건 주택을 낙찰 받아" -/
  f6 : w.rival = .auctionBuyer
  /-- [s7] 원문: "1998. 7. 18. 인천지방법원 부천지원 접수 제113139호로 설정된 제1순위 근저당권에 기하여 수원지방법원에 경매신청을 하였고" -/
  f7 : w.seniorDate = some 19980718
  /-- [s7] 원문: "경기도 수원시 권선구" -/
  f8 : w.site = some .gyeonggi
  /-- [s8] 원문: "현관문상의 표시대로 호수를 '101'호로 전입신고를 하였고" -/
  f9 : w.labelAsBuilt = true
  /-- [s8] 원문: "그 후에 작성된 집합건축물대장상에도 역시 호수가 현황대로 '101'호로 기재되었으나" -/
  f10 : w.labelAsLedger = true

theorem holding (w : World) (hf : Findings w) : Perfected w ∧ LabelNotice w := by
  obtain ⟨x, hx, hle⟩ := hf.f4
  exact ⟨⟨19970204, x, 19970204, hx, hf.f5, hle, Nat.le_refl _⟩, ⟨_, hf.f5⟩, Or.inl ⟨hf.f9, hf.f10⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 22000000
    site := some .gyeonggi
    delivered := some 19970126
    registered := some 19970204
    rival := .auctionBuyer
    seniorDate := some 19980718
    labelAsBuilt := true
    labelAsLedger := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2002Da1796
