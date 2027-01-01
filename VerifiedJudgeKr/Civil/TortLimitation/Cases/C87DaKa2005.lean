import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1988-12-27 선고 87다카2005 (손해배상(산))

원문: precedent-kr `민사/대법원/대법원_1988-12-27_87다카2005.md` (sha256 `4b5beaeb6c8d44a2…`).
문장 대장: `docs/tort766/ledger/87다카2005.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C87DaKa2005

namespace I1

/-!
## 쟁점 87다카2005-1 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s10] 원문: "원고의 1986.11.17.자 확장청구부분에 대하여 소멸시효가 완성되었다고 판단한 것은 불법행위로 인한 손해배상청구권의 소멸시효가산일에관한 법리를 오해하여 판결에 영향을 미친 위법을 저지른 것"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고의 1986.11.17.자 확장청구부분" -/
  f2 : w.claimDate = some 19861117
  /-- [s9] 원문: "1986.3.31.치료종결을 하였는데 치료종결 당시 요추부 및 우측고관절의 운동장애와 동통 및 우측하지에 전반적인 근위축과 제1족 및 우측하지에 감각둔마의 증상이 있는 것으로 판명되었던 사실" -/
  f3 : w.laterFoundOn = some 19860331

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "노동능력상실의 원인이 된 후유증을 갖게 되리라는 사정은 이 사건 사고발생 당시는 물론 1984.1.12. 중간치료당시에도 판명하기 어려웠던 것으로 보여진다" -/
  a1 : w.laterUnforeseen

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ShortInTime w := by
  exact ⟨19861117, hf.f2, not_done_of_unknown (n := 19860331) (fun e he => .laterDamage _ hf.f3 ha.a1 he) (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19861117
    laterFoundOn := some 19860331
    laterUnforeseen := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C87DaKa2005
