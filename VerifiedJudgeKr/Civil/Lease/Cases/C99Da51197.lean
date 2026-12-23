import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2001-06-12 선고 99다51197 (사해행위취소등·건물명도)

원문: precedent-kr `민사/대법원/대법원_2001-06-12_99다51197_51203.md` (sha256 `ae7df1485331826d…`).
문장 대장: `docs/lease3/ledger/99다51197.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C99Da51197

namespace I2

/-!
## 쟁점 99다51197-2 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s16] 원문: "소외 4의 임차권은 이 사건 부동산이 경락되는 경우 선순위의 근저당권보다 뒤에 대항력을 갖춘 것으로서 소멸할 운명에 처하여"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "소외 4가 1996. 4. 1. 소외 1과 사이에 그 주택 부분에 관하여 임대차계약을 체결한 후" -/
  f1 : w.leased = true
  /-- [s15] 원문: "이 사건 부동산 중 2층 주택 부분에 관하여 임차보증금을 3,500만 원으로 하는 임대차계약을 체결한 후" -/
  f2 : w.premises = .dwelling
  /-- [s16] 원문: "소외 4가 1996. 4. 1. 소외 1과 사이에 그 주택 부분에 관하여 임대차계약을 체결한 후 그 해 5월 1일 전입신고를 마치고" -/
  f3 : w.registered = some 19960501
  /-- [s15] 원문: "1995. 5. 11. 자로 채권최고액을 금 5,600만 원으로 한 세류1동 새마을금고 명의의 1번 근저당권" -/
  f4 : w.rival = .secured
  /-- [s15] 원문: "1995. 5. 11. 자로 채권최고액을 금 5,600만 원으로 한 세류1동 새마을금고 명의의 1번 근저당권" -/
  f5 : w.rivalDate = some 19950511
  /-- [s15] 원문: "임차보증금을 3,500만 원으로 하는 임대차계약" -/
  f6 : w.deposit = some 35000000
  /-- [s15] 원문: "1997. 5. 19.에서야 임대차계약서에 확정일자를 받았으며" -/
  f7 : w.fixedDate = some 19970519

theorem holding (w : World) (hf : Findings w) : ¬ Opposable w := by
  exact not_opposable_of_not_effective w 19950511 (by simp [refDate, hf.f4, hf.f5])
    (not_effective_of_registered_late w 19950511 19960501 hf.f3 (by decide))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    registered := some 19960501
    rival := .secured
    rivalDate := some 19950511
    deposit := some 35000000
    fixedDate := some 19970519 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Lease.Cases.C99Da51197
