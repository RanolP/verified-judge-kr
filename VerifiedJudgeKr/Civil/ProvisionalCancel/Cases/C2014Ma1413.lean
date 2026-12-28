import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 2014-10-16 선고 2014마1413 (가압류취소)

원문: precedent-kr `민사/대법원/대법원_2014-10-16_2014마1413.md` (sha256 `5c09a001002c4025…`).
원심: 서울중앙지방법원 2014-07-24 선고 2014라60, precedent-kr `민사/하급심/서울중앙지방법원_2014-07-24_2014라60.md` (sha256 `6ef83c00e8d3369f…`).
문장 대장: `docs/prov288/ledger/2014마1413.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2014Ma1413

namespace I1

/-!
## 쟁점 2014마1413-1 — 보정용

법원의 결론: 신청할 자격이 있다
[s9] 원문: "원심의 위와 같은 판단은 정당하고, 거기에 보전처분 취소의 신청인적격이나 민사집행법 제288조 제1항 후문의 이해관계인에 관한 법리를 오해한 잘못이 없다"

**미증명** (rule_gap): 법원은 가압류 목적물 양수인에 대한 채권자가 제288조 제1항 제3호의 이해관계인에 해당한다고 했다(s7, s9). 규칙에는 어떤 사람이 이해관계인인지 정하는 법리가 없어 w.interested로만 받는데, 그 점이 바로 다툼이므로 전제로 받으면 순환이다. 신청인이 양수인을 대위하여 신청했다고 말한 구절은 없어 subrogee로 적지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "신청외인 등에 대한 국세 채권자인 신청인" -/
  f1 : w.applicant = some .outsider
  /-- [원심 서울중앙지방법원 2014-07-24 선고 2014라60 · a20] 원문: "이 사건 가압류 결정의 취소를 구하는 신청을 하였는데"
  상급심에서 파기·배척되지 않음: 신청의 사유는 다툼이 없는 경위이고, 대법원은 신청인 적격에 관한 원심 판단을 정당하다고 하며 재항고를 기각했다(s9, s10). -/
  f2 : w.remedy = some .cancel
  /-- [원심 서울중앙지방법원 2014-07-24 선고 2014라60 · a20] 원문: "이 사건 가압류가 집행된 후 3년간 본안 소송을 제기하지 아니하였음을 이유로"
  상급심에서 파기·배척되지 않음: 신청의 사유는 다툼이 없는 경위이고, 대법원은 신청인 적격에 관한 원심 판단을 정당하다고 하며 재항고를 기각했다(s9, s10). -/
  f3 : w.ground = some .noSuit

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Standing w ↔ w.interested := by
  simp [Standing, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    applicant := some .outsider
    remedy := some .cancel
    ground := some .noSuit }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C2014Ma1413
