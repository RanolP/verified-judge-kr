import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2008-04-10 선고 2007다38908 (건물명도·소유권이전등기)

원문: precedent-kr `민사/대법원/대법원_2008-04-10_2007다38908_38915.md` (sha256 `5263b37611d4b323…`).
문장 대장: `docs/lease3/ledger/2007다38908.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2007Da38908

namespace I1

/-!
## 쟁점 2007다38908-1 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s9] 원문: "피고로서는 앞서 본 법리에 따라 이 사건 분양계약의 해제에도 불구하고 자신의 임차권을 원고에게 대항할 수 있다고 볼 것이다"

**미증명** (vocab_gap): OppRequisites는 상대방의 종류에 따른 기준일(refDate)과 그 전의 대항요건 구비를 요구한다. 이 사건의 상대방(원고)은 임대인의 임대권원의 바탕인 분양계약을 해제한 분양자(원소유자)로서 Rival의 양수인·경매 매수인·담보물권자·채권자 어느 것도 아니고(민법 제548조 제1항 단서의 제3자 보호 문제), 견줄 기준일이 될 해제일도 판결문에 날짜가 없다('그 후 … 분양계약을 해제한 사실'). 이 법이 적용되는 임대차라는 점, 대항요건 구비, 임대권한 없음 사유의 부존재만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "소외 1은 2004. 2. 18. 소외 2로부터 원고가 분양한 이 사건 아파트의 수분양자 지위를 양수하고 같은 날 피고에게 이 사건 아파트를 임대한 사실" -/
  f1 : w.leased = true
  /-- [s9] 원문: "같은 날 피고에게 이 사건 아파트를 임대한 사실" -/
  f2 : w.premises = .dwelling
  /-- [s9] 원문: "소외 1은 2004. 2. 18. 소외 2로부터 원고가 분양한 이 사건 아파트의 수분양자 지위를 양수하고 같은 날 피고에게 이 사건 아파트를 임대한 사실" -/
  f3 : w.lessor = .nonOwner
  /-- [s9] 원문: "소외 1은 위 대출금채무를 상환하거나 이를 담보대출로 전환하지도 아니하였지만 2004. 2. 26. 이 사건 아파트의 관리사무실로부터 정상적으로 열쇠를 교부받아 피고를 이 사건 아파트에 입주케 하였고" -/
  f4 : w.delivered = some 20040226
  /-- [s9] 원문: "소외 1은 위 대출금채무를 상환하거나 이를 담보대출로 전환하지도 아니하였지만 2004. 2. 26. 이 사건 아파트의 관리사무실로부터 정상적으로 열쇠를 교부받아 피고를 이 사건 아파트에 입주케 하였고, 같은 날 피고는 주민등록전입신고를 마친 사실" -/
  f5 : w.registered = some 20040226

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "소외 1에게 적법한 임대권한이 있다고 보아 피고가 그 임차권을 원고에게 대항할 수 있다고 판단하여 원고의 이 사건 청구를 기각한 결론에 있어서는 정당하다" -/
  a1 : w.lessorAuthorized

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : LeaseCovered w ∧ Perfected w ∧ ¬ NoTitle w := by
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, ⟨20040226, 20040226, 20040226, hf.f4, hf.f5, Nat.le_refl _, Nat.le_refl _⟩, fun h => h.2 ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lessor := .nonOwner
    delivered := some 20040226
    registered := some 20040226 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2007Da38908
