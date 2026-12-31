import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2026-05-08 선고 2024다321829 (주주총회결의무효부존재확인등의소[해임된 이사들이 해임된 이사 내지 주주로서 자신들을 해임한 주주총회결의의 부존재 내지 무효 확인을 구하는 사건])

원문: precedent-kr `민사/대법원/대법원_2026-05-08_2024다321829.md` (sha256 `a28f2234fa69e94e…`).
문장 대장: `docs/shmeet376/ledger/2024다321829.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2024Da321829

namespace I1

/-!
## 쟁점 2024다321829-1 — 검증용(사후 검증)

법원의 결론: 결의를 다투는 소가 부적법하거나 기간이 지났다
[s58] 원문: "원고들에게 이 사건 제4 결의의 부존재 또는 무효 확인을 통하여 회복될 수 있는 권리 또는 법률상의 지위가 없다고 본 원심의 결론은 정당하고"

**미증명** (rule_gap): 원고들이 이사도 주주도 아니라는 것이 바로 다툼이어서 plaintiff = stranger로 받지 않았다. 그 근거가 된 주주명부 기재와 명의개서, 앞 선임결의와 신주발행의 효력은 어휘에 없다. 부존재·무효확인의 소의 일반적인 확인의 이익도 규칙에 없다(StandingBad는 취소의 소의 원고적격이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피고는 2017. 1. 9. 부동산 시행업 등을 목적으로 하여 설립된 주식회사로" -/
  f1 : w.defendantCompany = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendantCompany := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2024다321829-2 — 검증용(사후 검증)

법원의 결론: 결의에 하자(취소·부존재·무효 사유)가 있다
[s52] 원문: "주주 전원의 서면결의로써 한 이 사건 제2 결의 역시 유효하다고 보기 어렵다"

**미증명** (rule_gap): 서면결의를 한 소외 11·12가 의결권을 행사할 주주인지가 바로 다툼이다. 두 사람을 주주로 적은 2022. 2. 11.자 주주명부가 있고, 대법원은 작성 권한 없는 사람이 만들었으므로 적법하지 않다고 했다(s53). 이 판단은 앞선 결의들의 효력에 기대고 있어 규칙으로 옮기지 못했다. 명의개서를 청구한 적이 없으면(s54) 명부에 이름이 있어도 적법하지 않다는 법리를 일반론으로 말한 판결도 찾지 못했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "2022. 2. 11. 소외 7, 소외 8, 소외 9, 소외 10을 피고의 사내이사에서, 소외 7을 피고의 대표이사에서 각각 해임하고, 원고 2, 원고 3을 피고의 사내이사로, 원고 2를 피고의 대표이사로 각각 선임하는 내용 등의 주주전원 서면결의서를 작성하였고" -/
  f1 : w.meetingDate = some 20220211
  /-- [s20] 원문: "피고의 주식 총 100주" -/
  f2 : w.total = some 100

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 20220211
    total := some 100 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C2024Da321829
