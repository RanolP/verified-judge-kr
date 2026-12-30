import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 2023-02-23 선고 2022후10012 (권리범위확인(디))

원문: precedent-kr `특허/대법원/대법원_2023-02-23_2022후10012.md` (sha256 `3835d6d9c7bc5ce3…`).
문장 대장: `docs/design33/ledger/2022후10012.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C2022Hu10012

namespace I1

/-!
## 쟁점 2022후10012-1 — 보정용

법원의 결론: 예외 규정의 근거가 된 공지디자인에 기초한 자유실시디자인 주장은 허용되지 않는다
[s22] 원문: "이 사건 공지디자인으로부터 쉽게 창작할 수 있는 자유실시디자인이어서 권리범위에 속하지 않는다는 주장은 허용되지 않는다"

이 판결이 스스로 세운 법리로 증명함: grace_free_use
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "2014. 11. 21.에 이 사건 공지디자인을 디자인등록출원하여" -/
  f1 : w.filed = some 20141121
  /-- [s20] 원문: "피고의 이 사건 공지디자인은 2014. 7. 3. 공지되었고" -/
  f2 : w.firstDisclosed = some 20140703
  /-- [s21] 원문: "신규성 상실의 예외에 해당한다고 주장하며" -/
  f3 : w.graceInvoked = some true
  /-- [s20] 원문: "피고의 이 사건 공지디자인" -/
  f4 : w.ownDesign = some true
  /-- [s21] 원문: "이를 증명할 수 있는 서류를 첨부하여 심판청구에 대한 답변서를 제출하였다" -/
  f5 : w.statedLater = some .invalidityAnswer
  /-- [s21] 원문: "이 사건 공지디자인이 구 디자인보호법(2017. 3. 21. 법률 제14686호로 개정되기 전의 것, 이하 같다) 제36조 제1항의 신규성 상실의 예외에 해당한다고 주장하며" -/
  f6 : w.claimedThis = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.officialPublication = none
  /-- [s20] 원문: "피고의 이 사건 공지디자인은 2014. 7. 3. 공지되었고" -/
  f8 : w.priorDate = some 20140703

theorem holding (w : World) (hf : Findings w) : FreeUseBarred w := by
  refine ⟨⟨_, hf.f1, by decide⟩, hf.f3, hf.f4, Or.inl ⟨_, hf.f1, by decide⟩, ?_, ?_, Or.inr (Or.inl hf.f6), Or.inr ?_⟩
  · refine ⟨_, _, hf.f1, hf.f2, by decide, Or.inl (by decide), ?_⟩
    intro p hp
    rw [hf.f8] at hp
    cases hp
    decide
  · exact ⟨_, hf.f1, Or.inr (Or.inr (Or.inl ⟨by decide, by simp [hf.f5]⟩))⟩
  · simp [hf.f7]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 20141121
    firstDisclosed := some 20140703
    graceInvoked := some true
    ownDesign := some true
    statedLater := some .invalidityAnswer
    claimedThis := some true
    priorDate := some 20140703 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2022후10012-2 — 보정용

법원의 결론: 확인대상디자인이 등록디자인의 권리범위에 속하지 않는다
[s29] 원문: "확인대상디자인이 이 사건 등록디자인의 권리범위에 속하지 않는다는 결론은 정당하므로"

**미증명** (vocab_gap): 순환: 확인대상디자인이 등록디자인과 유사하지 않다(¬ targetSimilar)는 다툰 평가를 받아야만 선다. 그 밖에 권리범위를 벗어난다고 볼 근거는 대법원이 인정하지 않았다.
-/

end I2

end VJK.Design.Cases.C2022Hu10012
