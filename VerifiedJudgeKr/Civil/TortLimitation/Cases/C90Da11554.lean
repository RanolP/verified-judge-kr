import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1991-07-12 선고 90다11554 (해고무효확인등)

원문: precedent-kr `민사/대법원/대법원_1991-07-12_90다11554.md` (sha256 `1f3fe26529b4cb8f…`).
문장 대장: `docs/tort766/ledger/90다11554.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C90Da11554

namespace I2

/-!
## 쟁점 90다11554-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(기산점·중단 등 심리 미진으로 파기환송)
[s15] 원문: "위 원고의 손해배상채권의 소멸시효기간은 위 일실급료나 일실퇴직금을 지급할 날로부터 진행한다고 볼 것이다"

**미증명** (court_undetermined): 대법원은 단기시효의 기산점이 청문회가 열린 1988. 12.경이 아니라 각 일실급료·일실퇴직금을 지급할 날이라는 법리만 밝히고 파기환송했다. 시효가 완성되었는지는 판단하지 않았고, 소 제기일(claimDate)과 각 지급일의 날짜를 말하는 구절도 없다. 손해를 안 날이 지급일마다 따로 있는 급료 묶음(1980. 9. 1.부터 1982. 9. 26.까지의 일실급료와 일실퇴직금)이어서 knewOn 하나의 날짜로 옮기지도 못했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "불법행위로 인한 손해배상청구의 소로서 구하는" -/
  f1 : w.basis = .tort

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C90Da11554
