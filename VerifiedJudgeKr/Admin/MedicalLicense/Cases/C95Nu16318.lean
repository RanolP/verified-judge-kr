import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 1996-02-23 선고 95누16318 (의사면허자격정지처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1996-02-23_95누16318.md` (sha256 `5bf09174b7bf3002…`).
문장 대장: `docs/med66/ledger/95누16318.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C95Nu16318

namespace I1

/-!
## 쟁점 95누16318-1 — 보정용

법원의 결론: 제재·처분의 사유(위반)가 있다
[s9] 원문: "원심의 위와 같은 인정판단은 정당하고"

**미증명** (no_facts): 본문 위반과 거짓 진단서 작성은 증명된다. 처분이 든 구 제3호(이 법 위반)로 사유가 서려면 Breach17이 필요하고, 그것은 단서(48시간 안 사망, 진찰한 의사의 부득이한 사유)에 해당하지 않는다는 사실까지 요구하는데 판결문이 이를 직접 말하지 않는다. 위반이 명백하다는 결론을 otherBreach로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 1991. 7. 10.부터 1992. 10. 28.까지 사이에 4차례에 걸쳐" -/
  f1 : w.actor = some .self
  /-- [s9] 원문: "허위진단서를 각 작성하여 준 사실" -/
  f2 : w.docKind = some .certificate
  /-- [s9] 원문: "실제로 진찰하지 아니하고" -/
  f3 : w.examined = some false
  /-- [s9] 원문: "분만예정일이나 분만일을 실제와 다르게 기재한 허위진단서" -/
  f4 : w.contentTrue = some false
  /-- [s9] 원문: "피고가 1994. 12. 30. 같은 법 제53조 제1항 제3호를 적용하여" -/
  f5 : w.dispDate = some 19941230
  /-- [s9] 원문: "같은 법 제53조 제1항 제3호를 적용하여" -/
  f6 : w.ground = some .other

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OwnAct w ∧ Breach17Body w ∧ FalseDoc w := by
  exact ⟨Or.inl hf.f1, ⟨⟨_, hf.f2⟩, Or.inl hf.f3⟩, Or.inl ⟨hf.f2, hf.f4⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actor := some .self
    docKind := some .certificate
    examined := some false
    contentTrue := some false
    dispDate := some 19941230
    ground := some .other }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 95누16318-2 — 보정용

법원의 결론: 규칙 밖의 쟁점에 대한 결론(처분 권한, 소의 이익, 절차 등)
[s13] 원문: "그 처분이 처분기준에 관한 위 보건복지부령이 제정되지 아니한 상태에서 이루어졌다고 하여 그 처분이 위법하다고 할 수는 없다"

**미증명** (rule_gap): 처분기준을 정한 부령의 법적 성질(행정청 안의 사무처리준칙)과 부령이 없는 상태의 처분의 효력은 규칙이 다루지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고가 1994. 12. 30. 같은 법 제53조 제1항 제3호를 적용하여" -/
  f1 : w.dispDate = some 19941230

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 19941230 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.MedicalLicense.Cases.C95Nu16318
