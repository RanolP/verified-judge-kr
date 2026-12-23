import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1977-06-07 선고 76다2008 (토지청산금)

원문: precedent-kr `민사/대법원/대법원_1977-06-07_76다2008.md` (sha256 `c6a76c0e79c5834b…`).
문장 대장: `docs/tort766/ledger/76다2008.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C76Da2008

namespace I1

/-!
## 쟁점 76다2008-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(기산점·중단 등 심리 미진으로 파기환송)
[s11] 원문: "민법 제766조의 소멸시효의 기산점에 관한 법리를 오해한 나머지 이에 관한 심리를 다하지 못한 위법이 있다 할 것이므로"

**미증명** (court_undetermined): 대법원은 환지처분공고일(1969.12.18)에 손해를 알았다고 본 원심 판단을 받아들이지 않고, 원고들이 환지처분의 위법성을 구체적으로 인식한 때가 언제인지는 원심이 심리하여 확정할 사실에 따라 판단될 것이라며 파기환송했다. 안 날을 확정하지 않았으므로 시효 완성 여부의 결론이 없다. '판례변경(1975.4.22) 뒤에야 비로소 위법성을 인식할 수 있게 될 것'이라는 구절은 '별다른 사정이 없는 이상'이 붙은 추론이어서 knewOn 판단으로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "원고 등의 위 토지에 대한 소유권의 상실은 피고 소속 공무원의 직무집행상의 불법행위에 기한 것으로서 피고는 일응 원고들에게 그 손해를 배상할 의무가 있다고 판단한 후" -/
  f1 : w.basis = .tort
  /-- [s7] 원문: "1973.1.8에 이르러 비로소 이 사건 소를 제기하였음이 기록상 명백하므로" -/
  f2 : w.claimDate = some 19730108

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19730108 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C76Da2008
