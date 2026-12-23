import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1999-03-23 선고 98다30285 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1999-03-23_98다30285.md` (sha256 `5fa97c92bee3a821…`).
문장 대장: `docs/tort766/ledger/98다30285.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C98Da30285

namespace I1

/-!
## 쟁점 98다30285-1 — hold-out(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s12] 원문: "위 원고가 감사원에 진정서를 제출할 무렵 부당한 설계변경으로 인한 손해를 알았다고 본 원심의 조치는 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: knew_concrete
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "불법행위의 소멸시효에 있어서 그 기산점에 관한 법리오해" -/
  f1 : w.basis = .tort
  /-- [s12] 원문: "원고의 이 사건 소는 그로부터 3년이 이미 경과한 1995. 4. 20. 제기되었음이 기록상 명백하므로" -/
  f2 : w.claimDate = some 19950420

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "감사원에 진정서를 제출한 1991. 11. 25.경에는 이러한 부당한 설계변경으로 인한 손해 및 그 가해자를 알았다고 봄이 상당하고" -/
  a1 : ∃ k, w.knewOn k ∧ k ≤ 19911130

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lapsed w := by
  obtain ⟨k, hk, hle⟩ := ha.a1
  exact lapsed_of_short w (short_lapsed_intro w k 19950420 hf.f1 hk hf.f2 (addYears_lt_of_le hle (by decide)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19950420
    knewOn := fun d => d = 19911125 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl⟩, ⟨⟨19911125, rfl, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 98다30285-2 — hold-out(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s34] 원문: "1992. 4. 20. 이전의 재산상 손해 부분은 이미 3년의 소멸시효가 완성된 것으로 보아야 할 것인바"

**미증명** (vocab_gap): 준공지연이 계속되어 날마다 새로 생기는 손해 가운데 1992. 4. 20. 이전에 생긴 부분이 쟁점이다. 법원은 '1991. 11. 25. 이후에는 그 손해가 발생할 때마다 위 원고가 이를 알았다'고 판단했는데, 이는 손해가 생긴 날마다 안 날이 따로 있다는 뜻이어서 안 날을 한 청구권에 대한 술어(knewOn)로 두는 World로는 옮길 수 없다(rules_notes의 '계속적 불법행위에서 날마다 따로 진행하는 손해').
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "계속적 불법행위로 인한 손해배상청구권의 단기소멸시효의 기산점에 관한 법리오해" -/
  f1 : w.basis = .tort
  /-- [s34] 원문: "소장이 접수된 1995. 4. 20." -/
  f2 : w.claimDate = some 19950420

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19950420 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl⟩

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 98다30285-3 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(기산점·중단 등 심리 미진으로 파기환송)

**미증명** (court_undetermined): 1992. 4. 20. 뒤에 생긴 준공지연 손해 부분이 쟁점인데, 판결문에는 이 부분의 시효가 완성되지 않았다고 말하는 문장이 없다. 법원은 1992. 4. 20. 이전 부분의 시효 완성만 말하고(s34) 피고 대한민국 패소 부분 전부를 파기환송했다. 옛 값(unlawful)은 법리에서 미루어 얻은 결과다. 결론 문장이 있더라도 날마다 따로 진행하는 손해 묶음은 World의 어휘로 옮길 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "계속적 불법행위로 인한 손해배상청구권의 단기소멸시효의 기산점에 관한 법리오해" -/
  f1 : w.basis = .tort
  /-- [s34] 원문: "소장이 접수된 1995. 4. 20." -/
  f2 : w.claimDate = some 19950420

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19950420 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl⟩

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.TortLimitation.Cases.C98Da30285
