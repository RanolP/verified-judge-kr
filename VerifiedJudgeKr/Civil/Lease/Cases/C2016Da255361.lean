import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2022-05-26 선고 2016다255361 (부당이득금·부당이득금·임대보증금등청구의반소)

원문: precedent-kr `민사/대법원/대법원_2022-05-26_2016다255361_255378_255385.md` (sha256 `d926c95ab30d326b…`).
문장 대장: `docs/lease3/ledger/2016다255361.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2016Da255361

namespace I3

/-!
## 쟁점 2016다255361-3 — 검증용(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s76] 원문: "원심판결은 정당하고 상고이유 주장과 같이 임대인 지위, 신탁과 계약해석에 관한 법리를 오해한 잘못이 없다"

**미증명** (rule_gap): 법원이 판단한 것은 신탁으로 소유권을 이전받은 수탁자(대한주택보증)가 구 법 제3조 제3항의 양수인으로서 임대인의 지위를 승계했다는 점이다(s71, s76). 임대인 지위의 승계(구 제3조 제3항, 현행 제4항)와 수탁자가 양수인에 해당하는지는 규칙에 없다. 대항력(OppRequisites w)으로 옮기더라도 인도일·전입신고일이 판결문에 없어(입주는 '2012. 2.경', 전입신고는 날짜 없음) 2012. 3. 30. 등기 전에 대항요건을 갖췄는지를 끌어낼 수 없다. 이 법이 적용되는 임대차이고 대항요건(인도·전입신고)을 갖췄다는 부분만 증명했다. f3·f4의 출처 s70은 원심 판단을 소개한 문장이고 대법원이 s76에서 원심을 수긍했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "‘입주자 모집공고에 기재된 전환임대보증금을 임대보증금으로 하여 임대기간 5년인 임대차계약’을 각각 체결하였고" -/
  f1 : w.leased = true
  /-- [s13] 원문: "이 사건 임대아파트에 입주하였다" -/
  f2 : w.premises = .dwelling
  /-- [s70] 원문: "원고들은 임대차계약에 따라 이 사건 임대아파트를 인도받고" -/
  f3 : ∃ x : Nat, w.delivered = some x
  /-- [s70] 원문: "원고들은 임대차계약에 따라 이 사건 임대아파트를 인도받고 전입신고를 마쳤다" -/
  f4 : ∃ y : Nat, w.registered = some y
  /-- [s16] 원문: "대한주택보증 주식회사 앞으로 2012. 3. 23. 신탁을 원인으로 소유권이전등기를 하였다" -/
  f5 : w.rival = .transferee
  /-- [s16] 원문: "피고는 이 사건 임대아파트에 관하여 2012. 3. 30. 국제신탁에서 피고 앞으로 2012. 3. 27. 신탁재산 귀속을 원인으로 소유권이전등기를 하고, 같은 날 대한주택보증 주식회사 앞으로 2012. 3. 23. 신탁을 원인으로 소유권이전등기를 하였다" -/
  f6 : w.rivalDate = some 20120330

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : LeaseCovered w ∧ Perfected w ∧ refDate w = some 20120330 := by
  obtain ⟨x, hx⟩ := hf.f3
  obtain ⟨y, hy⟩ := hf.f4
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, ⟨max x y, x, y, hx, hy, by omega, by omega⟩, by simp [refDate, hf.f5, hf.f6]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delivered := some 20120201
    registered := some 20120201
    rivalDate := some 20120330 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.Lease.Cases.C2016Da255361
