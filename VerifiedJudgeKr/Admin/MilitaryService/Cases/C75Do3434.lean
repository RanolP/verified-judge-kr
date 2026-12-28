import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 1976-03-09 선고 75도3434 (병역법위반등의범죄처벌에관한특별조치법위반)

원문: precedent-kr `형사/대법원/대법원_1976-03-09_75도3434.md` (sha256 `687af2a6f36a9e88…`).
문장 대장: `docs/mil88/ledger/75도3434.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C75Do3434

namespace I1

/-!
## 쟁점 75도3434-1 — 보정용

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s14] 원문: "피고인에게 무죄를 선고한 1심판결을 유지하였음은 정당하며"

이 판결이 스스로 세운 법리로 증명함: served_sentence
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "징역 단기 2년 6월 장기 3년의 형을 선고받고" -/
  f1 : w.sentenceMonths = some 36
  /-- [s12] 원문: "그 가석방처분이 실효 또는 취소된 바 없이 위 잔여 형기기간이 경과한 사실" -/
  f2 : w.paroleCompleted = some true
  /-- [s12] 원문: "1970.6.20 가석방으로 출소된 바 있어" -/
  f3 : w.paroledOn = some 19700620
  /-- [s12] 원문: "형기만료 3개월을 앞두고" -/
  f4 : w.monthsLeft = some 3
  /-- [s12] 원문: "피고인은 1974.5.30.14:00경 현역병입영명령서를 받았으나" -/
  f5 : w.noticeOn = some 19740530
  /-- [s12] 원문: "현역병입영명령서를 받았으나" -/
  f6 : w.service = some .active

theorem holding (w : World) (hf : Findings w) : ¬ Evasion w := by
  refine not_evasion_of_void w (Or.inr (Or.inr ⟨hf.f6, 36, 19700620, 3, 19740530, hf.f1, by decide, hf.f2, hf.f3, hf.f4, hf.f5, by decide, by decide, by decide⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    sentenceMonths := some 36
    paroleCompleted := some true
    paroledOn := some 19700620
    monthsLeft := some 3
    noticeOn := some 19740530
    service := some .active }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C75Do3434
