import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2013-12-12 선고 2013다62223 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2013-12-12_2013다62223.md` (sha256 `082d959ddd9568e1…`).
문장 대장: `docs/lease3/ledger/2013다62223.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2013Da62223

namespace I1

/-!
## 쟁점 2013다62223-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s10] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: small_abuse
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고가 2011. 11. 11. 소외 1과 이 사건 주택에 관하여 임대차보증금을 2천만 원으로 하여 임대차계약(이하 ‘이 사건 임대차계약’이라 한다)을 체결한 후" -/
  f1 : w.leased = true
  /-- [s8] 원문: "이 사건 주택에 관하여 임대차보증금을 2천만 원으로 하여" -/
  f2 : w.deposit = some 20000000
  /-- [s8] 원문: "원고가 2011. 11. 11. 소외 1과 이 사건 주택에 관하여 임대차보증금을 2천만 원으로 하여 임대차계약(이하 ‘이 사건 임대차계약’이라 한다)을 체결한 후 같은 달 16일 이 사건 주택으로 전입신고를 마치고" -/
  f3 : w.registered = some 20111116
  /-- [s8] 원문: "원고가 2011. 11. 11. 소외 1과 이 사건 주택에 관하여 임대차보증금을 2천만 원으로 하여 임대차계약(이하 ‘이 사건 임대차계약’이라 한다)을 체결한 후 같은 달 16일 이 사건 주택으로 전입신고를 마치고 임대차계약서에 확정일자도 받았으며" -/
  f4 : w.fixedDate = some 20111116
  /-- [s8] 원문: "대전지방법원 2011. 5. 18. 접수 제56040호로 채권최고액 8,400만 원, 채무자 소외 4, 근저당권자 피고인 근저당권설정등기" -/
  f5 : w.rival = .secured
  /-- [s8] 원문: "대전지방법원 2011. 5. 18. 접수 제56040호로 채권최고액 8,400만 원, 채무자 소외 4, 근저당권자 피고인 근저당권설정등기" -/
  f6 : w.rivalDate = some 20110518
  /-- [s8] 원문: "이 사건 주택에 관하여 임대차보증금을" -/
  f7 : w.premises = .dwelling

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고는 소액임차인을 보호하기 위하여 경매개시결정 전에만 대항요건을 갖추면 우선변제권을 인정하는 주택임대차보호법을 악용하여 부당한 이득을 취하고자 임대차계약을 체결한 것으로 봄이 상당하고" -/
  a1 : w.abusive

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : SmallDefeated w := by
  exact Or.inr (Or.inr (Or.inl ⟨hf.f1, ha.a1⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 20000000
    registered := some 20111116
    fixedDate := some 20111116
    rival := .secured
    rivalDate := some 20110518
    abusive := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2013Da62223
