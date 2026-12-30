import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대전지법 홍성지원 1993-12-10 선고 93가합309 (손해배상(기))

원문: precedent-kr `민사/하급심/대전지법 홍성지원_1993-12-10_93가합309.md` (sha256 `021494db0d49112a…`).
문장 대장: `docs/sale573/ledger/93가합309.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C93GaHap309

namespace I1

/-!
## 쟁점 93가합309-1 — 보정용

법원의 결론: 담보책임을 물을 권리가 기간의 도과나 검사·통지의 해태로 막힌다
[s16] 원문: "원고의 위 매매계약에 대한 해제권은 이미 그 제척기간의 경과로서 소멸하였다 할 것이니"

**미증명** (rule_conflict): 법원은 타인 권리 매매의 해제권(제570조)에 존속기간 규정이 없지만 형성권이므로 계약일부터 10년의 제척기간에 걸린다고 보아 소멸했다고 했다. 규칙에는 이 10년 제척기간의 법리가 없고, f1만으로 NoPeriod와 ¬ Lapsed(막히지 않는다는 쪽의 목표)가 나와 법원과 반대가 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 부동산이 위 학교법인 성균관대학의 소유로서, 원고가 이를 피고로부터 매수하였으나 결국 그 소유권을 취득하지 못하게 되었음은 앞서 본 바와 같으므로" -/
  f1 : w.basis = some .wholeRight
  /-- [s9] 원문: "원고는 1982.11.12. 피고와 사이에" -/
  f2 : w.contracted = onDay 19821112
  /-- [s16] 원문: "1993.3.12. 이 사건 소를 제기하였음은 기록상 명백하므로" -/
  f3 : w.sued = onDay 19930312

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .wholeRight
    contracted := onDay 19821112
    sued := onDay 19930312 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C93GaHap309
