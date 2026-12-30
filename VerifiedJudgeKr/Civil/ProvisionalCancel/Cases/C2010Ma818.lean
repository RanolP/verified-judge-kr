import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 2010-08-26 선고 2010마818 (가처분취소)

원문: precedent-kr `민사/대법원/대법원_2010-08-26_2010마818.md` (sha256 `1a3cb4a23b8eecc4…`).
문장 대장: `docs/prov288/ledger/2010마818.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2010Ma818

namespace I1

/-!
## 쟁점 2010마818-1 — 보정용

법원의 결론: 신청할 자격이 있다
[s21] 원문: "신청인은 민사집행법 제301조, 제288조에 의한 사정변경으로 인한 가처분 취소신청을 통해 이 사건 가처분의 취소를 구할 수 있다"

이 판결이 스스로 세운 법리로 증명함: transferee
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "신청인의 가처분 취소대상 부동산에 관한 소유권이전등기 경료는 위 가처분에 의해 무시될 수 없고" -/
  f1 : w.applicant = some .transferee
  /-- [s14] 원문: "이 사건 가처분결정의 취소를 구하고 있을 뿐" -/
  f2 : w.remedy = some .cancel
  /-- [s14] 원문: "신청인은 사정변경에 의한" -/
  f3 : w.ground = some .changed

theorem holding (w : World) (hf : Findings w) : Standing w := by
  simp [Standing, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    applicant := some .transferee
    remedy := some .cancel
    ground := some .changed }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010마818-2 — 보정용

법원의 결론: 신청인이 든 취소사유가 있다
[s21] 원문: "사정변경으로 인한 가처분 취소신청을 통해 이 사건 가처분의 취소를 구할 수 있다고 봄이 상당하므로"

**미증명** (rule_gap): [순환] 피보전권리가 없음이 분명한지(허가 전 매매계약에 기한 청구권인지, 나중에 받은 허가로 보완되는지)가 다툼이라 s20의 판단을 claimExtinguished로 받으면 결론을 받는 셈이다. 가처분 당시 토지거래허가가 없었고 2008. 11. 28.에야 받았다는 사실(s9, s13)에서 끌어낼 어휘와 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "신청인은 사정변경에 의한" -/
  f1 : w.ground = some .changed
  /-- [s19] 원문: "가처분결정 당시 피보전권리가 존재하지 않았다는 등의 신청인의 주장" -/
  f2 : w.circumstance = some .claimGone

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.claimExtinguished → CancelGround w := by
  intro h
  simpa [CancelGround, Changed, hf.f1, hf.f2] using h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    circumstance := some .claimGone }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ProvisionalCancel.Cases.C2010Ma818
