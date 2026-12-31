import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1998-07-10 선고 98다7001 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1998-07-10_98다7001.md` (sha256 `92ed6df7fda04071…`).
문장 대장: `docs/tort766/ledger/98다7001.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C98Da7001

namespace I2

/-!
## 쟁점 98다7001-2 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s16] 원문: "소멸시효가 이미 완성되었다는 피고의 항변을 배척한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: exercisable_start, service_comp_bar
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고 산하 군부대에서 복무하다가" -/
  f1 : w.debtor = .state
  /-- [s16] 원문: "국가배상법 제2조 제1항 본문에 기한 손해배상청구권" -/
  f2 : w.basis = .tort
  /-- [s10] 원문: "피고를 상대로 1993. 6. 7. 춘천지방법원 영월지원 93가합(사건번호 1 생략)으로 손해배상 청구소송을 제기하였으나" -/
  f3 : w.claimDate = some 19930607
  /-- [s16] 원문: "1996. 9. 18.에 제기된 이 사건 소" -/
  f4 : w.refiledDate = some 19960918
  /-- [s10] 원문: "같은 해 3. 7.경 서울북부보훈지청장으로부터 보훈수혜 대상이 아니라는 통지를 받았고" -/
  f5 : ∃ n, w.pensionDeniedOn = some n ∧ 19960301 ≤ n ∧ n ≤ 19960331

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "원고 1의 상해는 국가배상법 제2조 단서 소정의 군인이 전투·훈련 기타 직무집행과 관련하여 입은 공상" -/
  a1 : w.serviceInjury

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : RefiledInTime w := by
  obtain ⟨n, hn, h1, _⟩ := hf.f5
  refine ⟨19960918, hf.f4, not_done_of_barred (n := n) (fun e he => .serviceComp n hf.f2 ?_ ha.a1 hn he) (le_addYears_of_le h1 (by decide))⟩
  simp [hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .tort
    debtor := .state
    claimDate := some 19930607
    refiledDate := some 19960918
    pensionDeniedOn := some 19960307
    serviceInjury := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, ⟨_, rfl, by decide, by decide⟩⟩, ⟨trivial⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C98Da7001
