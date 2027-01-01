import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 2019-05-30 선고 2016두49808 (명예전역선발취소무효확인)

원문: precedent-kr `일반행정/대법원/대법원_2019-05-30_2016두49808.md` (sha256 `4d72174fc15c0aba…`).
문장 대장: `docs/admappeal27/ledger/2016두49808.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C2016Du49808

namespace I1

/-!
## 쟁점 2016두49808-1 — hold-out(사후 검증)

법원의 결론: 송달되지 않았거나 문제된 날까지 송달의 효력이 생기지 않았다
[s47] 원문: "이 사건 처분이 원고에 대한 전역명령이 효력을 발생한 이후인 2015. 4. 3.에야 비로소 원고에게 도달하여 그 효력이 발생하였으므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s46] 원문: "원고는 2015. 4. 3.에 이르러 2015. 3. 30.자로 명예전역 선발이 취소되었다는 처분통지서를 송달받았다" -/
  f1 : w.receivedOn = some 20150403
  /-- [s46] 원문: "처분통지서를 송달받았다" -/
  f2 : w.delivery ≠ some .publicNotice
  /-- [s44] 원문: "전역일자를 2015. 3. 31.로 하는 명예전역인사명령을 발령하였다" -/
  f3 : w.asOf = some 20150331
  /-- [s46] 원문: "원고는 2015. 4. 3.에 이르러 2015. 3. 30.자로 명예전역 선발이 취소되었다는 처분통지서를 송달받았다" -/
  f4 : ∀ r, w.eEntered = some r → 20150403 ≤ r

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "이 사건 처분은 문서로 해야 한다는 원심판단은 정당하다" -/
  a1 : ¬ w.otherMode

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ EffectiveBy w := by
  rintro (⟨_, a, ha, ⟨r, ⟨_, hr⟩ | ⟨_, hr⟩, hra⟩ | ⟨hp, _⟩⟩ | ⟨ho, _⟩)
  · rw [hf.f3] at ha
    rw [hf.f1] at hr
    cases ha
    cases hr
    exact absurd hra (by decide)
  · rw [hf.f3] at ha
    cases ha
    exact absurd (Nat.le_trans (hf.f4 r hr) hra) (by decide)
  · exact hf.f2 hp
  · exact ha.a1 ho

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    receivedOn := some 20150403
    delivery := some .paper
    asOf := some 20150331 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C2016Du49808
