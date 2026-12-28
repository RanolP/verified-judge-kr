import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 광주고등법원 2013-10-31 선고 2013누1033 (부당이득금반환결정처분취소)

원문: precedent-kr `일반행정/하급심/광주고등법원_2013-10-31_2013누1033.md` (sha256 `673b9de9315fc03f…`).
문장 대장: `docs/admappeal27/ledger/2013누1033.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C2013Nu1033

namespace I1

/-!
## 쟁점 2013누1033-1 — hold-out(사후 검증)

법원의 결론: 송달되지 않았거나 문제된 날까지 송달의 효력이 생기지 않았다
[s36] 원문: "그 송달 전까지는 그 처분의 효력이 발생하지 않았다고 할 것이고"

**미증명** (vocab_gap): 다툰 점은 2012. 4. 3. 먼저 송달된 '납부서'가 처분서인가(그 송달로 처분의 효력이 생겼는가)이다. World에는 보낸 문서가 처분서인지, 문서가 둘일 때 어느 것이 처분서인지를 말하는 필드가 없다. receivedOn에 반환명령서를 받은 날만 넣어 ¬ EffectiveBy를 끌어내면 납부서가 처분서가 아니라는 법원의 결론을 전제의 선택에 숨기게 되어 증명으로 하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "이 문서는 2012. 4. 25. 송달되었다" -/
  f1 : w.receivedOn = some 20120425
  /-- [s37] 원문: "2012. 4. 24.까지는 아직" -/
  f2 : w.asOf = some 20120424

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    receivedOn := some 20120425
    asOf := some 20120424 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C2013Nu1033
