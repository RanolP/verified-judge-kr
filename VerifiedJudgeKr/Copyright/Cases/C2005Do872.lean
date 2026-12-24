import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2007-12-14 선고 2005도872 (저작권법위반)

원문: precedent-kr `형사/대법원/대법원_2007-12-14_2005도872.md` (sha256 `93b7a2e8adbf45f5…`).
문장 대장: `docs/copyright/ledger/2005도872.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2005Do872

namespace I1

/-!
## 쟁점 2005도872-1 — 보정용

법원의 결론: 복제에 해당
[s16] 원문: "2000. 7. 1. 이후에는 같은 법 제2조 제14호의 복제에 해당한다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "공소외 2는 2000. 7. 26.경부터" -/
  f1 : w.actDate = some 20000726
  /-- [s16] 원문: "컴퓨터 하드디스크에 전자적으로 저장하여 고정하는 것일 뿐" -/
  f2 : w.savedDigitalFile

theorem holding (w : World) (hf : Findings w) : IsReproduction w := by
  exact .digitalSave 20000726 hf.f2 hf.f1 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20000726
    savedDigitalFile := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005도872-2 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s16] 원문: "피고인들이 복제권 침해행위의 방조범이 될 수 없다"

**미증명** (rule_gap): 형사 사건에서 2000. 7. 1. 이후의 다운로드라고 "단정하기 어려운" 것은 증명이 없다는 판단이다. 이를 그 뒤의 복제가 아니라는 요건 없음으로 바꾸는 규칙은 두지 않았다(사람이 정할 일). 개정 전 디지털 저장이 복제가 아니라는 법리에는 행위일이 개정 전이라는 사실이 필요한데 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "컴퓨터 하드디스크에 전자적으로 저장하여 고정하는 것일 뿐" -/
  f1 : w.savedDigitalFile

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "2000. 7. 1. 이후에 MP3 파일을 다운로드 받았다고 단정하기 어려운 공소외 4, 공소외 5" -/
  a1 : ¬ w.shownAfter20000701

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    savedDigitalFile := True
    shownAfter20000701 := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2005도872-3 — 보정용

법원의 결론: 배포에 해당하지 않음
[s12] 원문: "이러한 행위가 배포에 해당된다고는 할 수 없을 것이다"

이 판결이 스스로 세운 법리로 증명함: sharing_not_distribution
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "그 파일들을 자신들의 컴퓨터 공유폴더에 담아둠으로써" -/
  f1 : w.placedInSharedFolder

theorem holding (w : World) (hf : Findings w) : NotDistribution w := by
  exact .sharedFolder hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    placedInSharedFolder := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2005도872-4 — 보정용

법원의 결론: 방조 성립
[s17] 원문: "2000. 7. 1. 이후의 복제권 침해행위를 용이하게 해준 것이라고 볼 것이다"

이 판결이 스스로 세운 법리로 증명함: aiding_reproduction
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "프로그램을 개발하고 서버를 설치, 운영하면서" -/
  f1 : w.providedSharingService
  /-- [s15] 원문: "복제라는 결과에 이르게 됨을 예견하면서도" -/
  f2 : w.foresawInfringingUse
  /-- [s15] 원문: "공소외 2는 2000. 7. 26.경부터" -/
  f3 : w.actDate = some 20000726
  /-- [s16] 원문: "컴퓨터 하드디스크에 전자적으로 저장하여 고정하는 것일 뿐" -/
  f4 : w.savedDigitalFile
  /-- [s15] 원문: "대부분 정당한 허락 없는 음악파일의 복제" -/
  f5 : ¬ w.holderLicense

theorem holding (w : World) (hf : Findings w) : AidingOffense w := by
  exact ⟨.sharingService hf.f1, hf.f2, .digitalSave 20000726 hf.f4 hf.f3 (by decide), hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    providedSharingService := True
    foresawInfringingUse := True
    actDate := some 20000726
    savedDigitalFile := True
    holderLicense := False }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Copyright.Ledger.Cases.C2005Do872
