import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2017-11-09 선고 2013다26708 (손해배상(의)·손해배상(의)·손해배상(의)·손해배상(의))

원문: precedent-kr `민사/대법원/대법원_2017-11-09_2013다26708_26715_26722_26739.md` (sha256 `5523135aabfeb869…`).
문장 대장: `docs/tort766/ledger/2013다26708.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2013Da26708

namespace I3

/-!
## 쟁점 2013다26708-3 — 검증용(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s78] 원문: "원심의 위와 같은 판단은 모두 정당하다"

**미증명** (no_facts): 원고 10, 16, 37의 채권이 시효로 소멸했다는 원심 판단을 '그 판시와 같은 이유로'라고만 소개하고 수긍했다(s76, s78). 어느 기간(3년·10년)이 지났는지, 안 날·불법행위를 한 날(knewOn·tortOn)과 소 제기일(claimDate)을 말하는 구절이 없다. '소멸시효가 완성되었다'는 구절은 결론 자체여서 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s76] 원문: "피고 녹십자에 대한 불법행위에 기한 손해배상채권" -/
  f1 : w.basis = .tort
  /-- [s36] 원문: "피고 주식회사 녹십자홀딩스(당초 상호가 주식회사 녹십자였으나" -/
  f2 : w.debtor = .privateParty

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s77] 원문: "피고 녹십자의 소멸시효 항변이 신의성실의 원칙에 반하는 권리남용에 해당한다고 보기 어렵다" -/
  a1 : ¬ DefenseBarred w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, DefenseBarred, ReliefOn]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2013다26708-4 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s119] 원문: "원심의 위와 같은 판단은 정당하다"

**미증명** (no_facts): 원심은 원고별로 기산점(급성간염: 감염 최초 발견일부터 160일이 지난 때, 항바이러스치료를 받은 때, 만성간염: 실제 간 손상 증상이 발현한 때)을 정하고 그로부터 10년 안에 소가 제기되었다고 했고 대법원이 수긍했으나(s118, s119), 원고별 감염 발견일·치료일은 원심판결문 별지에 있을 뿐 이 판결문에 날짜가 없고 이 쟁점의 원고들 전체의 소 제기일을 말하는 구절도 없다(s71의 2004. 7. 30.은 원고 14의 소에 관한 것이다). '기산점으로부터 10년이 지나기 전에 이 사건 소를 제기하였고'는 날짜 없이 결론(장기 기간 미경과)을 되풀이하는 구절이어서 판단 전제로 받지 않았다. 원고 15, 23, 44에 대해서는 '10년 이전에 증상이 발현되었다고 인정할 만한 증거가 없다'는 증명책임 판단이어서 tortOn 명제로 옮기지 못했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s36] 원문: "피고 주식회사 녹십자홀딩스(당초 상호가 주식회사 녹십자였으나" -/
  f1 : w.debtor = .privateParty

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Civil.TortLimitation.Cases.C2013Da26708
