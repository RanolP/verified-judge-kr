import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2013-10-24 선고 2011두22747 (법인세징수처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-10-24_2011두22747.md` (sha256 `7c88e38676cb2ac2…`).
문장 대장: `docs/cit93/ledger/2011두22747.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2011Du22747

namespace I1

/-!
## 쟁점 2011두22747-1 — 보정용

법원의 결론: 과세(원천징수 포함)가 적법하다
[s14] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 과세관청이 명의자가 아닌 그 뒤의 자를 납세의무자로 삼아 처분했다는 문장이 판결 본문에 없다(`taxedAs = .owner`). 종전에 근거로 든 s12의 "원천납세의무자는 WPEP와 WPVI로 봄이 타당하다"(원심 판단, s14 수긍)은 누가 납세의무자인지에 대한 판단이지 과세관청이 누구에게 과세했는지가 아니다. 이 사실이 없으면 규칙상 명의자가 조약 혜택을 받는 경우를 배제할 수 없다. 귀속 3요건의 판단 전제는 그대로 둔다. 원심 서울고법 2011. 8. 23. 선고 2011누4758 판결은 PRECEDENT_KR에서 확인 못 함(파일명 검색, 하급심 폴더의 "England Holdings|Warburg|Warbug|워버그|이랜드월드" 검색: 2011누31859만 나오며 제1심이 2010구합16240인 다른 사건). 제1심 사건번호도 확인 못 함.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "「대한민국 정부와 말레이시아 정부 간의 소득에 대한 조세의 이중과세 회피와 탈세방지를 위한 협약」제4조" -/
  f1 : w.claimed = some .malaysia

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (4개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "소외 회사는 이 사건 전환사채의 취득에 관하여 형식상 거래당사자의 역할만을 수행하였을 뿐" -/
  a1 : w.nominalLacksControl
  /-- [s12] 원문: "그 실질적 주체는 미국의 유한 파트너십" -/
  a2 : w.otherControls
  /-- [s12] 원문: "이러한 형식과 실질의 괴리는 오로지 조세회피의 목적에서 비롯되었으므로" -/
  a3 : w.avoidancePurpose
  /-- [s12] 원문: "그 실질적 주체는 미국의 유한 파트너십(limited partnership)" -/
  a4 : w.ownerState = some .us

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimed := some .malaysia
    ownerState := some .us
    taxedAs := .owner
    nominalLacksControl := True
    otherControls := True
    avoidancePurpose := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2011Du22747
