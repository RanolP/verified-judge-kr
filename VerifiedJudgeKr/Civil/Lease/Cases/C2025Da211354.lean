import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2025-12-04 선고 2025다211354 (임대차보증금)

원문: precedent-kr `민사/대법원/대법원_2025-12-04_2025다211354.md` (sha256 `db3996c09f31e648…`).
문장 대장: `docs/lease3/ledger/2025다211354.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2025Da211354

namespace I1

/-!
## 쟁점 2025다211354-1 — 검증용(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s29] 원문: "임차인인 원고는 임대차의 공시방법인 ‘주택의 인도’ 요건을 갖추었다고 보아야 하고"

**미증명** (rule_gap): 임차인은 법 제3조 제2항의 법인이고, 법원은 법인이 선정한 입주자가 다가구주택의 다른 호실(205호)을 인도받고 전입신고를 마친 것으로 법인의 대항요건이 갖춰졌다고 보았다. 규칙은 법인 임차인(입주자의 인도·주민등록)을 다루지 않아 입주자의 인도·전입신고를 delivered·registered로 옮길 수 없다. 그 밖에 전입신고일이 판결문에 없고 인도일도 '2015. 3. 27.경'으로만 적혀 있어 Perfected·OppRequisites의 날짜 요건도 채울 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 다가구주택 중 305호(이하 ‘이 사건 305호’라 한다)를 임대차보증금 40,000,000원, 차임 월 140,000원, 임대차기간 2015. 3. 27.부터 2017. 3. 26.까지로 정하여 임차하되, 원고가 선정한 입주자인 제1심공동피고 3이 이 사건 305호를 인도받기로 하는 내용의 임대차계약(이하 ‘이 사건 임대차계약’이라 한다)을 체결하였다" -/
  f1 : w.leased = true
  /-- [s15] 원문: "이 사건 다가구주택 중 305호" -/
  f2 : w.premises = .dwelling
  /-- [s15] 원문: "이 사건 다가구주택의 소유자인 피고 및 제1심공동피고 2와 사이에" -/
  f3 : w.lessor = .owner
  /-- [s15] 원문: "임대차보증금 40,000,000원" -/
  f4 : w.deposit = some 40000000
  /-- [s19] 원문: "이 사건 다가구주택을 소외인에게 매도하였고" -/
  f5 : w.rival = .transferee
  /-- [s19] 원문: "2015. 10. 13. 소외인 앞으로 소유권이전등기를 마쳐주었다" -/
  f6 : w.rivalDate = some 20151013

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : LeaseCovered w ∧ refDate w = some 20151013 := by
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, by simp [refDate, hf.f5, hf.f6]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 40000000
    rivalDate := some 20151013 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2025Da211354
