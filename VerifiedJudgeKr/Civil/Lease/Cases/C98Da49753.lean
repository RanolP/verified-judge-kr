import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1999-04-23 선고 98다49753 (건물명도)

원문: precedent-kr `민사/대법원/대법원_1999-04-23_98다49753.md` (sha256 `4b1ab21640ff9bd5…`).
문장 대장: `docs/lease3/ledger/98다49753.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C98Da49753

namespace I1

/-!
## 쟁점 98다49753-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s12] 원문: "원고를 이 사건 건물에 대한 주택임대차보호법상의 양수인으로 인정한 조치는 옳다고 여겨지고"

**미증명** (no_facts): 판결문에 피고가 주민등록(전입신고)을 마쳤다거나 그 날짜를 말하는 구절이 없다(s11의 '임차인이 주택의 인도와 주민등록을 마친 이상'은 일반 법리 문장이다). 그래서 OppRequisites의 EffectiveBefore를 채울 수 없다. 또 명의수탁자인 원고가 1998. 6. 9. 조정으로 처분권한을 종국적으로 이전받아 '양수인'이 되었다는 것은 사실이 아니라 이 판결의 판단이어서 rival·rivalDate를 인정사실로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고는 1996. 1. 29. 소외인으로부터 이 사건 건물을 임대차보증금 70,000,000원, 임대기간 1996. 1. 20.부터 1998. 1. 19.까지(24개월)로 정하여 임차하고" -/
  f1 : w.leased = true
  /-- [s9] 원문: "연립주택 15세대 중 1세대인 원심판결 별지 목록 기재 부동산(이하 이 사건 건물이라고 한다)" -/
  f2 : w.premises = .dwelling
  /-- [s9] 원문: "이 사건 건물을 임대차보증금 70,000,000원" -/
  f3 : w.deposit = some 70000000
  /-- [s9] 원문: "피고는 1996. 1. 29. 소외인으로부터 이 사건 건물을 임대차보증금 70,000,000원, 임대기간 1996. 1. 20.부터 1998. 1. 19.까지(24개월)로 정하여 임차하고, 그 보증금 전액을 소외인에게 지급한 후, 같은 해 3. 31.부터 이 사건 건물을 점유 사용하고 있는 사실" -/
  f4 : w.delivered = some 19960331
  /-- [s12] 원문: "원고는 1995. 2. 18. 이 사건 건물에 대한 소유권보존등기를 경료함으로써 소외인으로부터 그 소유명의를 신탁 받았다가" -/
  f5 : w.lessor = .nonOwner

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.leased = true ∧ Housing w := by
  exact ⟨hf.f1, Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 70000000
    delivered := some 19960331
    lessor := .nonOwner }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C98Da49753
