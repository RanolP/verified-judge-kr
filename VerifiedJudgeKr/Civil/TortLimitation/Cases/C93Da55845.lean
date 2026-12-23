import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1994-01-25 선고 93다55845 (손해배상(자))

원문: precedent-kr `민사/대법원/대법원_1994-01-25_93다55845.md` (sha256 `7f535d4906b19336…`).
문장 대장: `docs/tort766/ledger/93다55845.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C93Da55845

namespace I1

/-!
## 쟁점 93다55845-1 — hold-out(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s8] 원문: "원심판결에 소론과 같이 불법행위로 인한 손해배상청구권의 소멸시효의 기산점에 관한 법리를 오해한 위법이 있다고 볼 수 없으므로, 논지는 이유가 없다"

**미증명** (no_facts): Lapsed w에는 권리행사일(w.claimDate)이 필요한데 판결문에 소 제기일을 적은 문장이 없다. 법원은 안 날(1988. 6. 28.)에 관한 원심 판단만 수긍했다. 그날부터 3년이 지난 1991. 6. 29. 현재 단기 시효기간이 지났다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "불법행위로 인한 손해배상청구권의 소멸시효의 기산점에 관한 법리를 오해한 위법이 있다고 볼 수 없으므로" -/
  f1 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "대법원이 1988.6.28. 이 사건 책상용 명패의 고안이 원고가 양수한 실용신안권의 권리범위에 속한다는 이유로 특허청 1987.5.26.자 86항당157심결을 파기하고 사건을 특허청 항고심판소에 환송하는 판결(87후83)을 선고하였을 때, 원고가 피고들이 자신의 실용신안권을 침해한 사실과 그로 인한 손해 및 가해자들을 현실적 구체적으로 알았다고 본 원심의 판단은 정당한 것으로 수긍이 되고" -/
  a1 : w.knewOn 19880628

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ShortRunOut w 19910629 := by
  exact ⟨hf.f1, 19880628, ha.a1, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewOn := fun d => d = 19880628 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C93Da55845
