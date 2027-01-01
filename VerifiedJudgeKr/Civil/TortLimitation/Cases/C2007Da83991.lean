import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2011-05-26 선고 2007다83991 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2011-05-26_2007다83991.md` (sha256 `fe39d0446078eaf8…`).
문장 대장: `docs/tort766/ledger/2007다83991.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2007Da83991

namespace I2

/-!
## 쟁점 2007다83991-2 — 보정용

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s30] 원문: "그 단기소멸시효가 완성되었다고 판단한 것은 정당한 것으로 수긍이 간다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "피고 소유의 크레인 106호기의 설치·보존상의 하자로 인한 공작물책임을 묻는 원고의 예비적 청구" -/
  f1 : w.basis = .tort
  /-- [s30] 원문: "원고의 예비적 청구는 이 사건 사고일로부터 3년이 넘은 2007. 2. 1.에 제기된 것으로서" -/
  f2 : w.claimDate = some 20070201
  /-- [s30] 원문: "이 사건 사고일로부터 3년이 넘은 2007. 2. 1.에 제기된 것" -/
  f3 : ∃ t, w.actDate = some t ∧ addYears t 3 < 20070201

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "이 사건 사고가 일어난 때에 원고가 ‘손해 및 가해자를 알았다’고 보고" -/
  a1 : ∀ t, w.actDate = some t → w.knewOn t

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lapsed w := by
  obtain ⟨t, ht, hlt⟩ := hf.f3
  exact lapsed_of_short w (short_lapsed_intro w t 20070201 hf.f1 (ha.a1 t ht) hf.f2 hlt)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20070201
    actDate := some 20030912
    knewOn := fun d => d = 20030912 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, ⟨20030912, rfl, by decide⟩⟩, ⟨fun t ht => (Option.some.inj ht).symm⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2007Da83991
