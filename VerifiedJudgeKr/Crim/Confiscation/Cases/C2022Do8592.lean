import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2022-12-29 선고 2022도8592 (도박공간개설)

원문: precedent-kr `형사/대법원/대법원_2022-12-29_2022도8592.md` (sha256 `9a0f0b8ac1d483ff…`).
문장 대장: `docs/confisc48/ledger/2022도8592.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2022Do8592

namespace I1

/-!
## 쟁점 2022도8592-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 없다
[s10] 원문: "추징에 관한 법리를 오해함으로써 판결에 영향을 미친 잘못이 없다"

**미증명** (no_facts): 재산 한 몫은 피고인이 직접 도박에 참가하려고 보냈거나 참가해 얻은 2,280만 원이다. 부정 결론에는 원인 사실이 공소제기되지 않았다는 사실(crimeFact = uncharged)이 필요한데, 원심은 도박죄가 도박공간개설죄와 별개의 범죄라고만 했고(s9) 도박이 공소제기되지 않았다고 명시한 구절은 없다. "도박공간개설로 얻은 범죄수익이 아니다"는 다툰 점에 대한 판단이라 전제로 받으면 순환이고, 유죄로 인정된 죄가 아닌 다른 범죄로 얻었다는 관계를 나타내는 Link도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고인 명의 계좌 및 피고인이 사용하던 계좌로 송금된 271,860,962원 중" -/
  f1 : w.asset = some .account

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .account }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2022Do8592
