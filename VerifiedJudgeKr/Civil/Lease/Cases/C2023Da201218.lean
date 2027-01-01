import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2023-05-18 선고 2023다201218 (보증금반환·건물인도)

원문: precedent-kr `민사/대법원/대법원_2023-05-18_2023다201218_201225.md` (sha256 `168e2f2c28310842…`).
문장 대장: `docs/lease3/ledger/2023다201218.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2023Da201218

namespace I1

/-!
## 쟁점 2023다201218-1 — 검증용(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s35] 원문: "원고는 분양계약의 해제에도 불구하고 자신의 임차권을 소외 3이나 주택 양수인인 피고 1에게 대항할 수 있다"

이 판결이 스스로 세운 법리로 증명함: rescission_third_party
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (11개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "소외 1과 이 사건 주택에 관하여 임대차보증금 8,900만 원, 임대차기간 2017. 10. 13.부터 2020. 3. 12.까지로 정하여 임차하는 임대차계약(이하 ‘이 사건 임대차계약’이라 한다)을 체결하였다" -/
  f1 : w.leased = true
  /-- [s20] 원문: "이 사건 주택에 관하여 임대차보증금 8,900만 원" -/
  f2 : w.premises = .dwelling
  /-- [s21] 원문: "임대차계약은 이 건물을 매수하는 소외 1을 임대인으로 하여 계약을 진행하고 계약일 현재 등기상 명의인 소외 3" -/
  f3 : w.lessor = .nonOwner
  /-- [s20] 원문: "임대차보증금 8,900만 원" -/
  f4 : w.deposit = some 89000000
  /-- [s25] 원문: "원고는 그 무렵 이 사건 주택을 인도받아 점유하기 시작하였고, 2018. 3. 2. 이 사건 주택에 주민등록 전입신고를 하였으며" -/
  f5 : ∃ x : Nat, w.delivered = some x ∧ x ≤ 20180302
  /-- [s25] 원문: "2018. 3. 2. 이 사건 주택에 주민등록 전입신고를 하였으며" -/
  f6 : w.registered = some 20180302
  /-- [s25] 원문: "2018. 3. 2. 이 사건 주택에 주민등록 전입신고를 하였으며, 같은 날 임대차계약서에 확정일자를 받았다" -/
  f7 : w.fixedDate = some 20180302
  /-- [s31] 원문: "이 사건 주택에 관하여 2019. 4. 4.자 매매를 원인으로 한 소유권이전등기를 마쳤다" -/
  f8 : w.rival = .transferee
  /-- [s31] 원문: "2019. 4. 5. 이 사건 주택에 관하여 2019. 4. 4.자 매매를 원인으로 한 소유권이전등기를 마쳤다" -/
  f9 : w.rivalDate = some 20190405
  /-- [s15] 원문: "2016. 12. 6. 소외 2 명의의 소유권보존등기가 마쳐졌다" -/
  f10 : ∀ p : Nat, w.provisionalDate = some p → 20161206 ≤ p
  /-- [s27] 원문: "2018. 3. 9. 소외 1에게 이 사건 분양계약을 해제한다는 취지의 내용증명우편물을 발송하면서" -/
  f11 : ∃ r : Nat, w.rescindedOn = some r ∧ 20180309 ≤ r

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s34] 원문: "원고는 분양계약에 기초하여 적법한 임대권한을 가진 소외 1로부터" -/
  a1 : w.lessorAuthorized

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : RescissionSafe w ∧ OppRequisites w := by
  obtain ⟨x, hx, hxb⟩ := hf.f5
  obtain ⟨r, hr, hrb⟩ := hf.f11
  exact ⟨⟨⟨hf.f1, Or.inl hf.f2⟩, Or.inr (Or.inl ha.a1), r, hr, effective_intro w r x 20180302 hx hf.f6 (by omega) (by omega)⟩,
    ⟨hf.f1, Or.inl hf.f2⟩, 20190405, by simp [refDate, hf.f8, hf.f9], effective_intro w 20190405 x 20180302 hx hf.f6 (by omega) (by decide), Or.inr (Or.inr (by decide)), fun _ p hp => Nat.le_trans (by decide) (hf.f10 p hp)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lessor := .nonOwner
    deposit := some 89000000
    delivered := some 20171013
    registered := some 20180302
    fixedDate := some 20180302
    rivalDate := some 20190405
    rescindedOn := some 20180309 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2023Da201218
