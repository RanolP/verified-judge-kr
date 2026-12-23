import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2000-01-05 선고 99마4307 (부동산강제경매)

원문: precedent-kr `민사/대법원/대법원_2000-01-05_99마4307.md` (sha256 `39201784ec3572f1…`).
문장 대장: `docs/lease3/ledger/99마4307.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C99Ma4307

namespace I1

/-!
## 쟁점 99마4307-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s7] 원문: "대항력을 갖춘 임차인임을 내세워 인도명령을 다투는 것은 특별한 사정이 없는 한 금반언 및 신의칙에 위배되어 허용되지 아니한다"

**미증명** (rule_gap): 법원은 점유자가 임대차계약이 없고 일체의 권리를 주장하지 않겠다는 확인서를 근저당권자(뒤의 낙찰자)에게 두 차례 써 주고서 이를 번복하여 대항력 있는 임차인임을 내세우는 것이 금반언·신의칙에 위배된다는 이유로 원심결정을 파기했다(s7). 신의칙·금반언은 OppDefeated의 사유(통정허위표시, 임대권한 없음, 공시 효력 없음, 대항요건 상실)에 없다(rules_notes.md의 '규칙에 없는 것'). 법원이 덧붙인 '진정한 임차인이라고 인정하기도 어렵다'(s8)는 통정허위표시라는 판단도, 계약이 없었다는 확정적 인정도 아니고 심리미진·채증법칙 위배로 환송하면서 한 증거 평가여서 w.sham이나 w.leased = false로 옮기지 않았다. 원심이 인정한 임차일·인도·전입신고일(s6)은 대법원이 사실오인이라고 본 부분에 걸려 전제로 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "이 사건 아파트의 소유자인 재항고외 1" -/
  f1 : w.premises = .dwelling
  /-- [s7] 원문: "재항고인이 이 사건 아파트에 관한 경매를 신청하여 그 경매절차에서 이 사건 아파트를 낙찰받은" -/
  f2 : w.rival = .auctionBuyer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .auctionBuyer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C99Ma4307
