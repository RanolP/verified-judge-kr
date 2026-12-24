import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2012-01-12 선고 2010다57497 (손해배상)

원문: precedent-kr `민사/대법원/대법원_2012-01-12_2010다57497.md` (sha256 `76de6895832f72ad…`).
문장 대장: `docs/copyright/ledger/2010다57497.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2010Da57497

namespace I1

/-!
## 쟁점 2010다57497-1 — 보정용

법원의 결론: 공중에 대한 전송임
[s11] 원문: "원고의 공중송신권 또는 전송권을 침해한다고 봄이 상당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "위 서비스를 이미 구입한 이용자들은 계속 이용할 수 있었던" -/
  f1 : w.continuedServiceToBuyers

theorem holding (w : World) (hf : Findings w) : CommunicationToPublic w := by
  exact .toBuyers hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    continuedServiceToBuyers := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010다57497-2 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s13] 원문: "원고의 복제권을 침해한다고 할 수 없으니"

**미증명** (rule_gap): 서버 파일의 다운로드 서비스 제공이 사업자의 복제인지다. "유형물에 고정하는 것 등에 해당한다고 볼 수 없"다는 판단이 곧 결론이고, 송신하는 자는 복제 주체가 아니라는 일반 법리가 판결문에 없다.
-/

end I2

namespace I3

/-!
## 쟁점 2010다57497-3 — 보정용

법원의 결론: 성명표시권 침해
[s17] 원문: "원고의 성명표시권을 침해한 것으로 보아야 할 것임에도"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "가사보기 서비스에서만 작곡자의 성명을 ‘소외인’으로 잘못 표시" -/
  f1 : w.misnamedAuthorInService

theorem holding (w : World) (hf : Findings w) : AttributionBreach w := by
  exact .misnamed hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    misnamedAuthorInService := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I5

/-!
## 쟁점 2010다57497-5 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s25] 원문: "원심의 위와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: link_no_use
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "링크의 직접적인 행위 주체가 아니라 인터넷 이용자들이 개인 블로그 등에 걸어 놓은 링크의 대상 사이트의 운영자의 지위에 있을 뿐" -/
  f1 : w.onlyTargetOfUserLinks

theorem holding (w : World) (hf : Findings w) : NotInfringes w := by
  exact .noUse (.linkTarget hf.f1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    onlyTargetOfUserLinks := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I5

namespace I6

/-!
## 쟁점 2010다57497-6 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s27] 원문: "원심의 위와 같은 판단도 수긍할 수 있고"

**미증명** (no_facts): 동일성을 해할 정도의 변경인지가 다툼이다. "변경되었다고 볼 증거가 부족"하다는 판단뿐이고, 반주곡이 어떻게 달라졌거나 같은지의 사실이 없다. 빠진 사실: 반주곡과 원곡이 선율·화성·리듬에서 같거나 다른 점.
-/

end I6

end VJK.Copyright.Ledger.Cases.C2010Da57497
