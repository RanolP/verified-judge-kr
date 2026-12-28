import VerifiedJudgeKr.Design.Rules

/-!
# 특허법원 2021-05-07 선고 2020허5412 (권리범위확인(디))

원문: precedent-kr `특허/하급심/특허법원_2021-05-07_2020허5412.md` (sha256 `a3c88494e2b97764…`).
문장 대장: `docs/design33/ledger/2020허5412.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C2020Heo5412

namespace I1

/-!
## 쟁점 2020허5412-1 — 보정용

법원의 결론: 선행디자인이 출원 전에 공지되었거나 반포된 간행물에 실렸다
[s52] 원문: "이는 특별한 사정이 없는 한 공지된 디자인이라고 할 것이다"

**미증명** (vocab_gap): 순환: 불특정 다수인이 인식할 수 있었고(openToPublic) 받은 사람들에게 비밀유지의무가 없었다(¬ confined)는 다툰 평가를 받아야만 선다. 비밀유지약정은 '인정하기 부족'하다고만 해서 secrecyArranged로 옮기지 않았다(묵시적 비밀유지의무 자체가 다툰 점이다). 출원 전에 보냈다는 날짜 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.priority = none
  /-- [s10] 원문: "2018. 10. 24./ 2019. 5. 21." -/
  f2 : w.filed = some 20181024
  /-- [s50] 원문: "2018. 10. 23. 사진공장스튜디오를 통해 잉글랜더코리아에 이메일로 송부하였다" -/
  f3 : w.priorDate = some 20181023

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : BeforeFiling w := by
  simp only [BeforeFiling, hf.f1]
  exact Or.inr ⟨_, _, hf.f2, hf.f3, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 20181024
    priorDate := some 20181023 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2020허5412-2 — 보정용

법원의 결론: 확인대상디자인이 등록디자인의 권리범위에 속하지 않는다
[s70] 원문: "이 사건 등록디자인의 권리범위에 포함되지 아니한다"

**미증명** (vocab_gap): 순환: 선행디자인 2의 공지성과 확인대상디자인을 거기서 쉽게 창작할 수 있다(targetFromPrior)는 다툰 평가를 받아야만 선다. 또 예외 규정의 대상이어도 자유실시 항변을 할 수 있다는 판단은 규칙(FreeUseBarred)과 반대이고, 2021후10473이 이 판결을 파기했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "적극적 권리범위확인 심판을 청구하였다" -/
  f1 : w.scopeKind = some .positive
  /-- [s14] 원문: "피고가 생산하여" -/
  f2 : w.practises = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    scopeKind := some .positive
    practises := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Design.Cases.C2020Heo5412
