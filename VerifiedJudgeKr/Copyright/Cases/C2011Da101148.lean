import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2015-04-09 선고 2011다101148 (손해배상)

원문: precedent-kr `민사/대법원/대법원_2015-04-09_2011다101148.md` (sha256 `6c448a377654c972…`).
원심: 서울고등법원 2011-10-27 선고 2011나6870, precedent-kr `민사/하급심/서울고등법원_2011-10-27_2011나6870.md` (sha256 `97296d4294645e66…`).
문장 대장: `docs/copyright/ledger/2011다101148.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2011Da101148

namespace I1

/-!
## 쟁점 2011다101148-1 — 검증용(사후 검증)

법원의 결론: 침해(유죄·책임 인정 방향)
[s14] 원문: "원고에게 대항할 수는 없다"

이 판결이 스스로 세운 법리로 증명함: trustee_license
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고 금영’이라고만 한다)에게 이 사건 음악저작물에 관하여 이용허락을 한 사실" -/
  f1 : w.licenseOnlyFromTrustee
  /-- [s13] 원문: "2004. 4. 6.자로 해지되었다" -/
  f2 : w.trustTerminated
  /-- [s14] 원문: "노래반주기와 노래반주기용 DVD 타이틀 제조에 이용하는 행위" -/
  f3 : w.madeIntoMediaProducts

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "특별한 사정이 있다고 할 수도 없다" -/
  a1 : ¬ w.trusteeLicenseSucceeded
  /-- [s14] 원문: "이 사건 음악저작물의 저작권이 원저작권자인 원고에게 이전된 이상" -/
  a2 : w.workUndisputed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Infringes w .reproduction := by
  exact ⟨.undisputed ha.a2, .reverted hf.f2, .mediaProducts hf.f3, .trusteeLicenseEnded hf.f1 hf.f2 ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    licenseOnlyFromTrustee := True
    trustTerminated := True
    madeIntoMediaProducts := True
    trusteeLicenseSucceeded := False
    workUndisputed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011다101148-2 — 검증용(사후 검증)

법원의 결론: 동일성유지권 침해 아님
[s19] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (no_facts): "노래반주기에 이용할 때 일반적으로 통용되는 범위"를 넘는 변경인지가 다툼이다. 원심의 "범위를 초과하여 변경하였다고 보기 어렵다"가 곧 결론이고, 통용되는 범위가 어떤 것인지의 사실이 없다. 빠진 사실: 노래반주기에서 일반적으로 통용되는 변경 범위. 이 사건 반주의 변경 내용(선율 일부 변경, 원곡과 다른 코러스·랩·의성어 삽입)은 [s18]에 있다.
-/

end I2

namespace I3

/-!
## 쟁점 2011다101148-3 — 검증용(사후 검증)

법원의 결론: 침해(유죄·책임 인정 방향)
[s26] 원문: "이용허락의 범위를 벗어난 것으로 판단한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "2004. 4. 6.자로 해지되었다" -/
  f1 : w.trustTerminated
  /-- [s28] 원문: "인터넷 사이트의 음악서비스에 제공하면서" -/
  f2 : w.postedOnline
  /-- [원심 서울고등법원 2011-10-27 선고 2011나6870 · a38] 원문: "이 사건 음악저작물에 관하여 ‘노래반주기 전체’에 대하여 ‘정액제’로 포괄적 이용허락을 한 사실"
  상급심이 수긍함: [s26] "1998. 5. 15.자 이용허락의 범위를 벗어난 것으로 판단한 것은 정당하고" -/
  f3 : w.licensedMedium = some .karaokeMachine
  /-- [s26] 원문: "피고 금영의 인터넷 사이트상 이 사건 음악저작물 이용행위" -/
  f4 : w.usedMedium = some .internetSite

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "이 사건 음악저작물의 저작권이 원저작권자인 원고에게 이전된 이상" -/
  a1 : w.workUndisputed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Infringes w .interactiveTransmission := by
  exact ⟨.undisputed ha.a1, .reverted hf.f1, .posted hf.f2,
    .outsideMedium .karaokeMachine .internetSite hf.f3 hf.f4 (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    trustTerminated := True
    postedOnline := True
    licensedMedium := some .karaokeMachine
    usedMedium := some .internetSite
    workUndisputed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2011다101148-4 — 검증용(사후 검증)

법원의 결론: 성명표시권 침해
[s29] 원문: "원심의 이러한 판단은 정당한 것으로 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "작곡가를 소외인이라고 표시하거나, 작곡가를 표시하지 아니하여" -/
  f1 : w.misnamedAuthorInService

theorem holding (w : World) (hf : Findings w) : AttributionBreach w := by
  exact .misnamed hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    misnamedAuthorInService := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

namespace I5

/-!
## 쟁점 2011다101148-5 — 검증용(사후 검증)

법원의 결론: 동일성유지권 침해 아님
[s36] 원문: "원고의 동일성유지권을 침해한 것이라고 볼 수는 없다"

이 판결이 스스로 세운 법리로 증명함: partial_use_identity
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "음악저작물 중 미리듣기 서비스에 이용되는 부분 자체는 아무런 변경이 없는 점" -/
  f1 : w.usedPartUnchanged
  /-- [s34] 원문: "널리 행해지는 음악저작물의 이용 행태 중 하나" -/
  f2 : w.customaryPreviewUse

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s35] 원문: "일부만을 제공하는 것임을 쉽게 알 수 있으므로" -/
  a1 : w.partRecognizableAsPart
  /-- [s35] 원문: "오인되거나, 미리듣기 서비스로 인하여 이 사건 음악저작물에 표현된 원고의 사상·감정이 왜곡되거나 이 사건 음악저작물의 내용 또는 형식이 오인될 우려가 없다고 할 것이다" -/
  a2 : ¬ w.riskOfMisperception

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NoIdentityBreach w := by
  exact .partialUse hf.f1 hf.f2 ha.a1 ha.a2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    usedPartUnchanged := True
    customaryPreviewUse := True
    partRecognizableAsPart := True
    riskOfMisperception := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I5

namespace I6

/-!
## 쟁점 2011다101148-6 — 검증용(사후 검증)

법원의 결론: 침해(유죄·책임 인정 방향)
[s44] 원문: "원심의 이러한 판단은 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 싸이월드 운영자가 단순 매개자인지 직접 주체인지(및 고의·과실)가 다툼이다. "자신의 이름으로 … 서비스를 제공하였다"는 것이 곧 그 판단이고, 근거로 든 정보제공계약서의 조항이 적혀 있지 않다. 빠진 사실: 정보제공계약 조항, 싸이월드 운영자의 곡 선정·게시·과금 관여 내용.
-/

end I6

end VJK.Copyright.Ledger.Cases.C2011Da101148
