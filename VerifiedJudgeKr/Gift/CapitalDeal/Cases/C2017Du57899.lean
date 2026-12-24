import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2019-04-11 선고 2017두57899 (증여세경정거부처분취소[신주인수권부사채 거래의 증여세 과세요건에 관한 사건])

원문: precedent-kr `세무/대법원/대법원_2019-04-11_2017두57899.md` (sha256 `4f346d28ab146208…`).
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
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "제1호 (나)목이나 같은 항 제2호 (나)목을 증여세 과세의 근거" -/
  f1 : w.basis = some .convertible
  /-- [s11] 원문: "제1호 (나)목이나 같은 항 제2호 (나)목을 증여세 과세의 근거" -/
  f2 : w.cbItemNa = true
  /-- [s10] 원문: "이 사건 신주인수권을 원고에게 곧바로 매도" -/
  f3 : w.acquiredFromIssuer = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "구 자본시장법 제9조 제12항에 따른 인수인이 아니라" -/
  a1 : ¬ w.sellerUnderwriter

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  intro h
  exact not_underwriterRoute_of hf.f3 ha.a1 (h.route hf.f1 hf.f2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .convertible
    cbItemNa := true
    acquiredFromIssuer := some false
    sellerUnderwriter := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017두57899-2 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s44] 원문: "해석과 적용에 관한 법리를 오해한 잘못이 없다"

**미증명** (no_facts): 제42조 제3항의 적용 제외는 특수관계가 없는 자 사이의 거래에만 미친다. 원고와 신주인수권을 판 금융회사 사이에 특수관계가 없다고 말하는 구절이 판결문에 없다. 함께 다투어진 제2조 제4항 우회거래, 제40조 제1항 (가)목·제3호, 제35조도 평가 판단이라 규칙으로 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "제42조 제1항 제3호에 기해서도 과세할 수 없다" -/
  f1 : w.basis = some .reorg

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s32] 원문: "거래의 관행상 정당한 사유가 없다고도 볼 수 없으므로" -/
  a1 : w.justCause

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .reorg
    justCause := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.CapitalDeal.Cases.C2017Du57899
