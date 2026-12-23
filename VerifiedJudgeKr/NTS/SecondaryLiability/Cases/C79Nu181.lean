import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1980-02-12 선고 79누181 (제2차납세의무자지정처분취소)

원문: precedent-kr `세무/대법원/대법원_1980-02-12_79누181.md` (sha256 `99d892803722c41b…`).
문장 대장: `docs/nts39/ledger/79누181.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C79Nu181

namespace I1

/-!
## 쟁점 79누181-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s10] 원문: "40조 소정의 제2차 납세의무자가 아니라고 판단하고 있는 바, 원심이 위 인정과 판단을 위하여 거친 증거취사 관계를 기록에 대조하여 검토하니 원심의 조치는 정당하고"

**미증명** (vocab_gap): 법원이 수긍한 원심 인정은 '본건 주식양도는 국세의 납세의무종료일 및 납부기간종료일 이전인 1976.12.30 이루어진 사실'(s8)뿐이다. World에는 주식 양도일을 적을 필드가 없고, holders는 주된 납세의무 성립일 현재의 보유인데 판결문은 성립일을 날짜로 적지 않았으며('납세의무종료일'이라고만 했다) 그날 원고들이 주식을 전혀 갖고 있지 않았다고 말하는 구절도 없다. 그래서 '성립일 현재 본인 보유가 없다'는 전제를 구절에서 얻을 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s19] 원문: "1976.12.30경까지 원고 국도화학공업주식회사와 위 소외 회사는 (1) 서로 상대방의 주식을 보유하므로써 상호 자본참가 형식으로 결합되어 있었고" -/
  f2 : w.role = .shareholder

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I3

/-!
## 쟁점 79누181-3 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 진다
[s20] 원문: "위 소외 회사의 사업은 원고들에게나 적어도 원고 국도화학공업주식회사에게 양도되었다고 보여지므로"

**미증명** (court_undetermined): 법원은 사업이 원고들(적어도 원고 국도화학공업)에게 양도되었다고 보았을 뿐, '양수한 사업의 종류와 범위 및 그 사업에 관한 국세, 가산금 등'과 부담할 세액은 심리하지 않았다는 이유로 파기환송했다(s20~s22). 그 사업에 관한 국세인지(taxOfBusiness)와 시기 요건(Timing41)은 법원이 판단하지 않았고, 납부고지일·부과일을 적은 구절도 없어 조문 버전도 정해지지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "위 소외 회사의 사업은 원고들에게나 적어도 원고 국도화학공업주식회사에게 양도되었다고 보여지므로" -/
  a1 : w.comprehensive

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    comprehensive := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.SecondaryLiability.Cases.C79Nu181
