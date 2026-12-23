import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2026-02-26 선고 2025다210305 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2026-02-26_2025다210305.md` (sha256 `38040a68ee4de694…`).
문장 대장: `docs/lease3/ledger/2025다210305.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2025Da210305

namespace I1

/-!
## 쟁점 2025다210305-1 — 검증용(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s34] 원문: "피고가 대항력과 우선변제권을 상실하였다고 본 원심판단은 수긍할 수 있고"

**미증명** (rule_gap): 법원은 법인 임차인(법 제3조 제2항)이 선정한 입주자가 2017. 12. 8. 주택의 소유권이전등기를 마친 뒤에는 그 주민등록이 임대차를 공시하지 못해 대항력이 소멸하고 우선변제권도 잃는다고 보았다. 규칙은 법인 임차인(입주자의 인도·주민등록으로 갖추는 대항요건)을 다루지 않고, 임차인 쪽의 소유권 취득으로 대항요건이 없어지는 사유도 없다. PriLost의 lostDate는 임차인이 스스로 주민등록을 옮기거나 점유를 그만둔 날이어서 여기에 맞지 않고 배당요구 종기도 판결문에 없다. NoNoticeBefore는 근저당권 등기일(같은 날) 전의 모든 날에 공시 효력이 없어야 하는데 법원은 그 전의 공시 효력을 부정하지 않았다. 인도·주민등록·확정일자의 날짜도 '그 무렵'으로만 적혀 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고는 2012. 1. 12. 소외 1과 그 소유인 이 사건 부동산에 관하여 이 사건 임대차계약을 체결하였다" -/
  f1 : w.leased = true
  /-- [s10] 원문: "소외 1과 그 소유인 이 사건 부동산에 관하여" -/
  f2 : w.lessor = .owner
  /-- [s18] 원문: "근저당권자인 원고" -/
  f3 : w.rival = .secured
  /-- [s15] 원문: "○○은행 주식회사는 2017. 12. 8. 이 사건 부동산에 관하여 이 사건 근저당권설정등기를 마쳤고" -/
  f4 : w.rivalDate = some 20171208

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .secured
    rivalDate := some 20171208 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2025Da210305
