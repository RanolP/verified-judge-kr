import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1999-12-07 선고 98다42929 (환매채예수금등)

원문: precedent-kr `민사/대법원/대법원_1999-12-07_98다42929.md` (sha256 `a8eacfe174ad787f…`).
문장 대장: `docs/tort766/ledger/98다42929.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C98Da42929

namespace I3

/-!
## 쟁점 98다42929-3 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s20] 원문: "사용자인 파산회사가 횡령행위시로부터 10년이 경과하였다는 사실만을 내세워 소멸시효를 주장하는 것은 신의성실의 원칙에 반하여 권리남용에 해당한다고 보지 않을 수 없고"

**미증명** (rule_gap): 법원은 '소외 1(피용자)의 일련의 행위로 원고들의 권리행사나 시효중단이 불가능하거나 현저히 곤란하였다'(s20)고 보고, 그래서 피용자 본인의 시효 주장이 권리남용인 이상 사용자인 파산회사의 시효 주장도 권리남용이라고 했다. 규칙의 w.obstructed는 '채무자가' 권리행사를 곤란하게 한 경우인데, 이 쟁점의 채무자는 사용자(파산회사)이고 곤란하게 한 사람은 피용자다. 피용자의 방해 행위를 사용자의 시효 항변 배척으로 잇는 법리가 규칙에 없어, s20의 판단을 w.obstructed로 받으면 구절보다 넓게 말하게 된다. 그래서 판단 전제로 넣지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "동서증권 주식회사(이하 파산회사라 한다)" -/
  f1 : w.debtor = .privateParty
  /-- [s21] 원문: "위 원고들의 손해배상채권에 대한 소멸시효기간" -/
  f2 : w.basis = .tort

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .tort
    debtor := .privateParty }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.TortLimitation.Cases.C98Da42929
