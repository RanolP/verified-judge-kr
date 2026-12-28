import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 서울중앙지방법원 2020-07-16 선고 2019가합582601 (신주발행무효확인)

원문: precedent-kr `민사/하급심/서울중앙지방법원_2020-07-16_2019가합582601.md` (sha256 `5c476e5ccdcd5fe8…`).
문장 대장: `docs/corpnull429/ledger/2019가합582601.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2019GaHap582601

namespace I1

/-!
## 쟁점 2019가합582601-1 — hold-out(사후 검증)

법원의 결론: 제소기간이 지났다
[s30] 원문: "이 사건 소는 상법 제429조가 정한 출소기간을 도과하여 부적법하다"

**미증명** (rule_conflict): 법원은 신주인수권 행사로 낸 신주의 무효를 구하는 소를 실질적으로 사채 발행의 효력을 다투는 소로 보고, 사채 발행일(2016. 6. 30.)부터 6월을 세어 기간이 지났다고 했다. 규칙(exercise_period)은 행사로 낸 신주의 발행일(2019. 10. 21.)부터 세므로 2019. 11. 19.에 낸 소는 기간 안(Timely)이고 Late가 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "신주인수권(100,000주)을 행사하면서" -/
  f1 : w.act = some .exercise
  /-- [s27] 원문: "형식상 이 사건 신주 발행의 무효를 다투는" -/
  f2 : w.form = some .nullity
  /-- [s13] 원문: "소외인은 2019. 10. 21. 이 사건 신주인수권(100,000주)을 행사하면서 주식납입금 2,570,000,000원(신주인수권의 행사가격 : 주당 25,700원)을 피고에게 납입하였고, 피고는 피고의 보통주식 100,000주(액면금 500원, 이하 ‘이 사건 신주’라고 한다)를 소외인에게 발행하였다" -/
  f3 : w.actOn = some 20191021
  /-- [s29] 원문: "2019. 11. 19.에야 비로소 제기되었음이 기록상 분명하다" -/
  f4 : w.filedOn = some 20191119
  /-- [s13] 원문: "소외인은 2019. 10. 21. 이 사건 신주인수권(100,000주)을 행사하면서" -/
  f5 : w.exercisedByController = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .exercise
    form := some .nullity
    actOn := some 20191021
    filedOn := some 20191119
    exercisedByController := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2019GaHap582601
