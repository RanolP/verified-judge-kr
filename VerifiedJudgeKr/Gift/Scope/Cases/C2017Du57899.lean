import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2019-04-11 선고 2017두57899 (증여세경정거부처분취소[신주인수권부사채 거래의 증여세 과세요건에 관한 사건])

원문: precedent-kr `세무/대법원/대법원_2019-04-11_2017두57899.md` (sha256 `4f346d28ab146208…`).
원심: 서울고등법원 2017-07-14 선고 2016누40933, precedent-kr `세무/하급심/서울고등법원_2017-07-14_2016누40933.md` (sha256 `ea3d81fb2322840b…`).
문장 대장: `docs/gift2/ledger/2017두57899.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2017Du57899

namespace I1

/-!
## 쟁점 2017두57899-1 — 검증용(사후 검증)

법원의 결론: 과세할 수 없다
[s18] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이 구 상증세법 제40조 제1항 제1호 (나)목과 같은 항 제2호 (나)목의 해석·적용에 관한 법리를 오해하는 등의 잘못이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 회사로부터 신주인수권부사채를 취득하여" -/
  f1 : w.viaIntermediary
  /-- [s10] 원문: "이 사건 회사로부터 신주인수권부사채를 취득하여 위 사채에서 분리된 이 사건 신주인수권을 원고에게 곧바로 매도한 사실" -/
  f2 : ¬ w.directFromIssuer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "단지 이자수익 및 매도차익을 얻기 위한 투자자의 지위에서 신주인수권부사채를 취득하였다" -/
  a1 : ¬ w.resellPurpose

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Holds w .cbOverAllot := by
  intro h
  rcases h.2.2.2.1 with hd | ⟨_, hr⟩
  · exact hf.f2 hd
  · exact ha.a1 hr

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    viaIntermediary := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017두57899-2 — 검증용(사후 검증)

법원의 결론: 과세할 수 없다
[s44] 원문: "해석"

**미증명** (rule_gap): 처분을 다툰 근거는 법 제2조 제4항, 제35조 제2항, 제42조 제1항 제3호다. 제2조 제4항(재구성)과 제42조 제1항 제3호(자본거래, 원심 a79·a81의 제3항 예외)는 부분 증명했다. 제35조 제2항(특수관계 없는 자 사이의 저가·고가 양수도)에 해당하는 Ground가 이 영역 규칙에 없어 NotChargeable w를 말할 수 없다. 처분 근거 목록(w.grounds)도 옮기지 않았다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s35] 원문: "사업상 목적이 있는 거래에 해당한다" -/
  a1 : ¬ w.onlyTaxPurpose
  /-- [원심 서울고등법원 2017-07-14 선고 2016누40933 · a79] 원문: "거래상대방 모두 구 상증세법 제42조 제3항의 특수관계자가 아니라고 할 것이다"
  상급심이 수긍함: [s44] "해석과 적용에 관한 법리를 오해한 잘못이 없다" -/
  a2 : ¬ RelatedToCounterparty w
  /-- [원심 서울고등법원 2017-07-14 선고 2016누40933 · a81] 원문: "‘거래의 관행상 정당한 사유’가 있었다고 할 것이다"
  상급심이 수긍함: [s44] "해석과 적용에 관한 법리를 오해한 잘못이 없다" -/
  a3 : w.justifiedByPractice

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (ha : Assessments w) : ¬ Holds w .reconstructed ∧ ¬ Holds w .capitalTxn := by
  exact ⟨fun h => ha.a1 h.2.1, fun h => h.2.2.2 ⟨ha.a2, ha.a3⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    justifiedByPractice := True }

theorem consistent : Assessments model := by
  constructor <;> simp [model, World.base, RelatedToCounterparty]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.ScopeLedger.Cases.C2017Du57899
