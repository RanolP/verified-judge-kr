import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2026-07-22 선고 2022도5937 (상관모욕)

원문: precedent-kr `형사/대법원/대법원_2026-07-22_2022도5937.md` (sha256 `80639704fa63c255…`).
문장 대장: `docs/defamation/ledger/2022도5937.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2022Do5937

namespace I1

/-!
## 쟁점 2022도5937-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s82] 원문: "이러한 사실관계를 앞서 본 법리에 비추어 살펴보면, 피고인의 행위는 문서, 도화 또는 우상을 공시하거나 연설하는 것 또는 이에 상응하는 정도의 공연한 방법으로 상관을 모욕한 것이라고 볼 수 없어 군형법 제64조 제2항 상관모욕죄에 해당하지 않는다."

이 판결이 스스로 세운 법리로 증명함: superior_open_method
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s80] 원문: "상관인 대위 최○○에게" -/
  f1 : w.victimSuperior
  /-- [s80] 원문: "상관에 대한 불만이나 화난 감정을 충동적ㆍ단발적으로 내뱉거나 헤드셋을 집어 던져 표현하였고, 하사 윤○○ 등 3인은 피고인의 옆에서 각자 자신의 업무를 수행하던 중 우연히 피고인의 발언을 듣거나 피고인의 행동을 목격하였을 뿐이다" -/
  f2 : w.delivery = some .unaddressed

theorem holding (w : World) (hf : Findings w) : ¬ G64Insult w := by
  simp [G64Insult, OpenMethod, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    victimSuperior := True
    delivery := some .unaddressed }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2022Do5937
