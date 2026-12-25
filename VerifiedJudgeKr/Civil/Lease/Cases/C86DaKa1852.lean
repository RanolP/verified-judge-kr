import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1987-01-20 선고 86다카1852 (건물명도)

원문: precedent-kr `민사/대법원/대법원_1987-01-20_86다카1852.md` (sha256 `599747d0b8b6cf5a…`).
문장 대장: `docs/lease3/ledger/86다카1852.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C86DaKa1852

namespace I1

/-!
## 쟁점 86다카1852-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s11] 원문: "피고의 이 사건 동시이행의 항변이 신의성실의 원칙에 반하는 것이라고는 볼 수 없다 할 것이다"

**미증명** (rule_gap): 대법원이 판단한 것은 임차인의 동시이행 항변(임차보증금 반환 주장)이 신의성실의 원칙에 반하는지이고, 신의칙은 이 영역의 규칙에 없다. 또 대항력의 본문 요건(OppRequisites)을 보려 해도 판결문에 피고가 건물을 인도받은 날과 주민등록을 마친 날을 말하는 구절이 없다(주민등록은 아예 언급이 없다). '원고의 근저당권에 대항할 수 있는 피고의 임차권'이라는 구절은 결론 자체여서 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 건물에 대한 피고 주장의 임차권은 인정되지만" -/
  f1 : w.leased = true
  /-- [s8] 원문: "1985.1.23자 경락을 원인으로 하여 같은해 3.6자로 원고명의로 소유권이전등기가 경료되어 있는 사실" -/
  f2 : w.rival = .auctionBuyer
  /-- [s9] 원문: "1982.1.21 위 각 부동산에 채권최고액 80,000,000원에 원고 앞으로의 근저당권설정등기를 경료한 사실" -/
  f3 : w.seniorDate = some 19820121

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.leased = true ∧ refDate w = some 19820121 := by
  exact ⟨hf.f1, by simp [refDate, hf.f2, hf.f3]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .auctionBuyer
    seniorDate := some 19820121 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C86DaKa1852
