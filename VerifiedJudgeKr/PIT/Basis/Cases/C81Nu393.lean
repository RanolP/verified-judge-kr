import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1982-11-23 선고 81누393 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1982-11-23_81누393.md` (sha256 `db101cf0e36d4c2f…`).
문장 대장: `docs/pit96/ledger/81누393.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C81Nu393

namespace I3

/-!
## 쟁점 81누393-3 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s24] 원문: "피고가 상속 당시의 이 사건 부동산의 시가표준액을 취득가액으로 삼은 것은 잘못이라고 판단한 원심의 조치는 옳고"

이 판결이 스스로 세운 법리로 증명함: near_sale, normal_acq_value
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "1979.3.24 이를 소외 김만원에게 금 11,258,000원에 매도하였는바" -/
  f1 : ∃ d, w.transferDate = some d ∧ 19790324 ≤ d
  /-- [s14] 원문: "피고는 당초 1980.2.14에 원고들 3인을 연대납세의무자로 하여 양도소득세금 1,482,953원" -/
  f2 : ∃ d, w.transferDate = some d ∧ d ≤ 19800214
  /-- [s18] 원문: "소외 망 이상목이 1979.1.25 사망함으로써 원고들은 이 사건 과세대상인 서울 강서구 화곡동 소재 대지의 공유지분을 공동상속하였고" -/
  f3 : w.acqMode = some .inherit
  /-- [s18] 원문: "그후 불과 2개월만인 1979.3.24 이를 소외 김만원에게 금 11,258,000원에 매도하였는바" -/
  f4 : w.nearSalePrice = some 11258000
  /-- [s18] 원문: "1979.3.24 이를 소외 김만원에게 금 11,258,000원에 매도하였는바" -/
  f5 : w.transferPrice = some 11258000
  /-- [s18] 원문: "그 상속 당시와 양도시까지의 사이에 시가가 변동되었다고 볼만한 사정도 보이지 않았으며" -/
  f6 : w.priceMoved = some false
  /-- [s18] 원문: "그 취득에 소요된 실지거래가액을 상속 당시의 시가표준액인 금 9,065,277원으로 보아 이 사건 과세처분을 하였다는 것이고" -/
  f7 : w.acqUsed = some .standard

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "그 매매대금이 곧 상속 당시의 정상시가라고 봄이 상당하고" -/
  a1 : ¬ w.nearSaleAbnormal

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : AcqStdWrong w := by
  obtain ⟨d, hd, _⟩ := hf.f1
  obtain ⟨e, he, h2⟩ := hf.f2
  exact ⟨by simp only [OldActualEra, LawLacks, Lacks, he]; omega, Or.inl hf.f3,
    Or.inr ⟨_, hf.f4, hf.f6, ha.a1⟩, ⟨_, hf.f5⟩, hf.f7⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19790324
    acqMode := some .inherit
    nearSalePrice := some 11258000
    transferPrice := some 11258000
    priceMoved := some false
    acqUsed := some .standard }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨⟨19790324, by simp [model, World.base], by decide⟩, ⟨19790324, by simp [model, World.base], by decide⟩, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.Basis.Cases.C81Nu393
