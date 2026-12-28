import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2015-09-10 선고 2015다213308 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2015-09-10_2015다213308.md` (sha256 `ed8862075cca01fa…`).
문장 대장: `docs/shmeet376/ledger/2015다213308.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2015Da213308

namespace I1

/-!
## 쟁점 2015다213308-1 — 검증용(사후 검증)

법원의 결론: 보수 청구(보유)가 제388조로 막히지 않는다
[s15] 원문: "부당이득에 해당한다거나 그 보수에 관한 약정이 무효라는 원고의 주장을 배척한 원심의 결론은 수긍할 수 있고"

**미증명** (rule_gap): 실질적인 직무를 수행하지 않은 이사·감사의 보수청구권이 특별한 사정이 없는 한 부정되지 않는다는 법리와, 과다한 보수의 제한이 규칙에 없다. 지급된 돈이 직무의 대가인지는 다투어진 점이어서 payForOffice를 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고 1은 메가골프의 이사로 선임되어" -/
  f1 : w.office = some .director

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    office := some .director }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2015다213308-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s20] 원문: "보수를 정한 주주총회의 결의에 대한 증명책임에 관한 법리를 오해하여"

**미증명** (court_undetermined): 보수를 정한 총회 결의가 있었다는 증명책임이 이사·감사에게 있다고 하면서, 결의가 있었던 것으로 볼 수 있는지와 1인회사인지를 더 심리하라고 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고 1은 메가골프의 이사로 선임되어" -/
  f1 : w.office = some .director

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    office := some .director }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C2015Da213308
