import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2019-04-11 선고 2017두57899 (증여세경정거부처분취소[신주인수권부사채 거래의 증여세 과세요건에 관한 사건])

원문: precedent-kr `세무/대법원/대법원_2019-04-11_2017두57899.md` (sha256 `4f346d28ab146208…`).
원심: 서울고등법원 2017-07-14 선고 2016누40933, precedent-kr `세무/하급심/서울고등법원_2017-07-14_2016누40933.md` (sha256 `ea3d81fb2322840b…`).
제1심: 서울행정법원 2016-03-25 선고 2015구합70447, precedent-kr `세무/하급심/서울행정법원_2016-03-25_2015구합70447.md` (sha256 `c93e04a6ef3c58ea…`).
문장 대장: `docs/gift38/ledger/2017두57899.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2017Du57899

namespace I1

/-!
## 쟁점 2017두57899-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s18] 원문: "(나)목과 같은 항 제2호 (나)목의 해석·적용에 관한 법리를 오해하는 등의 잘못이 없다"

**미증명** (rule_gap): 인수인 해당 여부(구 증권거래법·자본시장법의 정의)가 쟁점인데 그 정의를 규칙에 담지 않았다. ‘인수인이 아니다’를 판단 전제로 받으면 법원의 결론을 반복하는 것이다. 발행법인으로부터 직접 취득하지 않은 사실만 사실인정에 남긴다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "제1호 (나)목이나 같은 항 제2호 (나)목을 증여세 과세의 근거" -/
  f1 : w.basis = some .convertible
  /-- [s11] 원문: "제1호 (나)목이나 같은 항 제2호 (나)목을 증여세 과세의 근거" -/
  f2 : w.cbItemNa = true
  /-- [s10] 원문: "이 사건 신주인수권을 원고에게 곧바로 매도" -/
  f3 : w.acquiredFromIssuer = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .convertible
    cbItemNa := true
    acquiredFromIssuer := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017두57899-2 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s44] 원문: "해석과 적용에 관한 법리를 오해한 잘못이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "제42조 제1항 제3호에 기해서도 과세할 수 없다" -/
  f1 : w.basis = some .reorg

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [원심 서울고등법원 2017-07-14 선고 2016누40933 · a81] 원문: "‘거래의 관행상 정당한 사유’가 있었다고 할 것이다"
  상급심이 수긍함: [s44] "해석과 적용에 관한 법리를 오해한 잘못이 없다" -/
  a1 : w.justCause
  /-- [원심 서울고등법원 2017-07-14 선고 2016누40933 · a79] 원문: "거래상대방 모두 구 상증세법 제42조 제3항의 특수관계자가 아니라고 할 것이다"
  상급심이 수긍함: [s44] "해석과 적용에 관한 법리를 오해한 잘못이 없다" -/
  a2 : ¬ w.related

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  intro h
  exact h.cause (Or.inl hf.f1) ⟨ha.a2, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .reorg
    justCause := True
    related := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.CapitalDeal.Cases.C2017Du57899
