import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2010-09-09 선고 2008다15865 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2010-09-09_2008다15865.md` (sha256 `4f9a1b4bc3308871…`).
문장 대장: `docs/tort766/ledger/2008다15865.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2008Da15865

namespace I1

/-!
## 쟁점 2008다15865-1 — 보정용

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s22] 원문: "이 사건 소멸시효 주장이 신의칙에 반한다거나 또는 국가가 소멸시효 완성을 주장하는 것은 신의칙상 제한되어야 한다는 주장을 배척한 것은 정당한 것으로 수긍할 수 있다"

**미증명** (no_facts): 판결문에 재임용거부일(불법행위를 한 날), 손해 및 가해자를 안 날, 소 제기일을 말하는 구절이 없다. 대법원은 기산점에 관한 원고 주장(종전 판례가 법률상 장애라서 2005. 1. 27.부터 진행한다)과 신의칙 주장을 배척한 원심을 수긍했을 뿐이어서 Lapsed w도 LateAfterRelief w도 끌어낼 전제가 없다. 법률상 장애/사실상 장애의 구분에 따른 기산점 다툼은 규칙이 다루지 않는다(rules_notes). 객관적 장애사유가 없다는 판단(s22)은 원고가 든 사유(종전 판례의 존재)에 한정된 것이라 barLiftedOn의 전칭 부정으로 옮기지 않았다. 채무자가 국가라는 점(w.debtor)은 판례내용에서 원고 주장을 소개하는 구절(s22 '국가가 소멸시효 완성을 주장하는 것은 신의칙상 제한되어야 한다는 주장')과 법리 문장(s21), 당사자 표시(s2)에만 나와 인정사실로 옮기지 않았다(검토에서 뺌).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "임기만료된 국공립대학 교원에 대한 재임용거부가 불법행위임을 이유로 하는 손해배상청구권" -/
  f1 : w.basis = .tort

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2008Da15865
