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

이 판결이 스스로 세운 법리로 증명함: land_permit_claim
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "신청인은 사정변경에 의한" -/
  f1 : w.ground = some .changed
  /-- [s13] 원문: "매수인인 피신청인들이 매매계약 체결 및 가처분 기입등기 경료 후 2008. 11. 28. 화성시장으로부터 토지거래계약에 관한 허가를 받아" -/
  f2 : w.circumstance = some (.unpermittedLand true)
  /-- [s15] 원문: "이 사건 가처분신청서에 피보전권리로 ‘소유권이전등기청구권’이 특정되어 있고" -/
  f3 : w.securedRight = some .transferRegistration

theorem holding (w : World) (hf : Findings w) : CancelGround w := by
  simp only [CancelGround, hf.f1, Changed, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    circumstance := some (.unpermittedLand true)
    securedRight := some .transferRegistration }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ProvisionalCancel.Cases.C2010Ma818
