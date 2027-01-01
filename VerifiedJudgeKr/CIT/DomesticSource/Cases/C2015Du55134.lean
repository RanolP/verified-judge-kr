import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2017-07-11 선고 2015두55134 (경정거부처분취소·법인세원천징수처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-07-11_2015두55134_55141.md` (sha256 `e9a5359f861d6bd0…`).
문장 대장: `docs/cit93/ledger/2015두55134.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2015Du55134

namespace I1

/-!
## 쟁점 2015두55134-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하다
[s31] 원문: "판단한 결론은 앞에서 본 법리에 기초한 것으로서"

**미증명** (no_facts): 과세관청이 명의자가 아닌 그 뒤의 자를 납세의무자로 삼아 처분했다는 문장이 판결 본문에 없다(`taxedAs = .owner`). 종전에 근거로 든 s43의 "이들에게 귀속되는 부분"(원심 판단)은 누가 납세의무자인지에 대한 판단이지 과세관청이 누구에게 과세했는지가 아니다. 이 사실이 없으면 규칙상 명의자가 조약 혜택을 받는 경우를 배제할 수 없다. 귀속 3요건의 판단 전제는 그대로 둔다. 하급심(서울고법 2014누74178·74185, 서울행법 2012구합39544·2013구합9076)을 모두 읽었다. 원천징수는 원고 1 회사(SCA)를 소득자로 한 지급명세서로 이뤄졌고(b31), 원고 2 회사에 대한 징수처분 문장(b21)은 누구를 귀속자로 삼았는지 말하지 않는다. 과세관청이 SCA를 도관이라 한 것은 소송상 주장(b26-b27)이고, 상위투자자를 실질귀속자로 본 b105는 2008년의 다른 처분이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "대한민국과 벨기에 간의 소득에 대한 조세의 이중과세회피 및 탈세방지를 위한 협약" -/
  f1 : w.claimed = some .belgium

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (4개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "형식적 역할 외에 다른 사업목적이나 활동을 한 정황이 없고" -/
  a1 : w.nominalLacksControl
  /-- [s28] 원문: "그 투자자금은 이 사건 상위투자자들의 자금으로 조달되었고" -/
  a2 : w.otherControls
  /-- [s27] 원문: "과세면제 혜택을 받을 목적으로 이 사건 주식의 인수계약을 체결하기 직전인" -/
  a3 : w.avoidancePurpose
  /-- [s13] 원문: "미국 델라웨어(Delaware)주 법률에 의하여 설립되어" -/
  a4 : w.ownerState = some .us ∨ w.ownerState = some .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimed := some .belgium
    ownerState := some .us
    taxedAs := .owner
    nominalLacksControl := True
    otherControls := True
    avoidancePurpose := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2015두55134-2 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s57] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이"

이 판결이 스스로 세운 법리로 증명함: substance, transparent_resident
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "외환은행 총 발행주식 중 51.02%인 329,042,672주(이하 ‘이 사건 주식’이라 한다)를 3,915,607,796,800원(이하 ‘이 사건 양도소득’이라 한다)에 양도하였다" -/
  f1 : w.asserted = .securities
  /-- [s56] 원문: "유한책임사원들에게 귀속되는 부분은 한·미 조세조약이 적용된다" -/
  f2 : w.claimed = some .us

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (5개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "형식적 역할 외에 다른 사업목적이나 활동을 한 정황이 없고" -/
  a1 : w.nominalLacksControl
  /-- [s28] 원문: "그 투자자금은 이 사건 상위투자자들의 자금으로 조달되었고" -/
  a2 : w.otherControls
  /-- [s27] 원문: "과세면제 혜택을 받을 목적으로 이 사건 주식의 인수계약을 체결하기 직전인" -/
  a3 : w.avoidancePurpose
  /-- [s56] 원문: "미국에서 납세의무를 부담한다고 봄이 타당하므로" -/
  a4 : w.liable
  /-- [s56] 원문: "이 사건 최종투자자들은 모두 미국 거주자" -/
  a5 : w.ownerState = some .us

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Taxable w := by
  refine not_taxable_of_shield ⟨.us, hf.f2, ⟨Or.inr ⟨⟨ha.a1, ha.a2, ha.a3⟩, ha.a5⟩, Or.inl ha.a4⟩, ?_⟩
  simp [Relief, TreatyExcluded, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .securities
    claimed := some .us
    ownerState := some .us
    taxedAs := .owner
    nominalLacksControl := True
    otherControls := True
    avoidancePurpose := True
    liable := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_, ?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.DomesticSource.Cases.C2015Du55134
