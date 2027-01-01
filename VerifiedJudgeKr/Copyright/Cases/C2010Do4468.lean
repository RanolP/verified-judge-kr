import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2010-09-09 선고 2010도4468 (저작권법위반)

원문: precedent-kr `형사/대법원/대법원_2010-09-09_2010도4468.md` (sha256 `133d989315b7cd3a…`).
문장 대장: `docs/copyright/ledger/2010도4468.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2010Do4468

namespace I1

/-!
## 쟁점 2010도4468-1 — 보정용

법원의 결론: 전시권 침해 불성립
[s9] 원문: "전시의 방법에 의한 저작재산권 침해죄를 구성하지는 아니한다"

이 판결이 스스로 세운 법리로 증명함: exhibition_scope
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "공동 번역한 "○○○○ ○○○" 번역본" -/
  f1 : w.claimIsTranslation

theorem holding (w : World) (hf : Findings w) : NoExhibitionInfringement w := by
  exact .translatedText hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimIsTranslation := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010도4468-2 — 보정용

법원의 결론: 저작자 허위표시 공표죄 불성립
[s10] 원문: "저작물을 공표한 행위에 해당한다고도 할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "번역본 자체가 아니라 그 도서의 표지 사진을 저자·역자·출판연도·면수·가격 등의 표시 및 간략한 소개문과 함께 △△△△△△연구원 인터넷 홈페이지에 링크된 도서출판 □□□ 사이트에 게시하였을 뿐인 사실" -/
  f1 : w.postedOnlyCoverAndIntro

theorem holding (w : World) (hf : Findings w) : NoFalseAttributionPublication w := by
  exact .introOnly hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    postedOnlyCoverAndIntro := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Copyright.Ledger.Cases.C2010Do4468
