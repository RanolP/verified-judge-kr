import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2019-07-25 선고 2018두33449 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-07-25_2018두33449.md` (sha256 `62b42dbfa1f27c64…`).
문장 대장: `docs/gift2/ledger/2018두33449.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2018Du33449

namespace I1

/-!
## 쟁점 2018두33449-1 — 검증용(사후 검증)

법원의 결론: 과세할 수 없다
[s21] 원문: "이 사건 사모투자전문회사는 구 자본시장법상 인수인이 아니라 투자수익을 얻으려는 투자자 지위에서 이 사건 신주인수권부사채를 취득하였다고 봄이 타당하다"

이 판결이 스스로 세운 법리로 증명함: underwriter_meaning
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 사모투자전문회사에 이 사건 신주인수권부사채를 발행하였다" -/
  f1 : w.viaIntermediary
  /-- [s16] 원문: "원고는 2012. 1. 11. 이 사건 사모투자전문회사로부터 이 사건 신주인수권증권을 매수한 다음" -/
  f2 : ¬ w.directFromIssuer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "투자수익을 얻으려는 투자자 지위에서 이 사건 신주인수권부사채를 취득하였다" -/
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
## 쟁점 2018두33449-2 — 검증용(사후 검증)

법원의 결론: 과세할 수 없다
[s40] 원문: "거래의 관행상 정당한 사유가 있으므로"

**미증명** (other): [전제 불수용] §42③ 예외의 두 요건 중 원고와 거래 상대방 사이에 특수관계가 없다는 사실이 적혀 있지 않다. 결론 문장에서 두 요건을 쪼개 받지 않았다. §2④ 부분도 종합 판단 문장뿐이다.
-/

end I2

end VJK.Gift.ScopeLedger.Cases.C2018Du33449
