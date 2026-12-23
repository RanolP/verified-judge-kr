import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1997-04-08 선고 96누16391 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-04-08_96누16391.md` (sha256 `81700bfeea5a42ae…`).
문장 대장: `docs/pit_onehouse/ledger/96누16391.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C96Nu16391

namespace I1

/-!
## 쟁점 96누16391-1 — 옛 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s9] 원문: "소득세법시행규칙 제6조 제4항 제1호에서 정하는 '근무상의 형편으로 세대 전원이 다른 시로 퇴거하는 경우'에 해당한다고 봄이 상당하다"

**미증명** (no_facts): OneHouseExcused w에는 양도일 현재 1주택(Single w)이 필요한데, 판결문에 원고 세대가 양도 당시 다른 주택을 소유하지 않았다는 인정사실 구절이 없다. 대법원은 부득이한 사유 해당 여부만 판단하고 파기환송했다. 본문 기간 요건은 보유기간(1989. 11. 19.~1992. 4. 23.)이 3년에 못 미쳐 채우지 못한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제5조 제6호 자목" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제15조 제1항 제3호" -/
  f2 : w.decreeBefore = some 14467
  /-- [s7] 원문: "1989. 11. 19. 서울 광진구 (주소 1 생략)(이하 이 사건 아파트라고 한다)을 취득한 사실" -/
  f3 : w.acquired = some 19891119
  /-- [s7] 원문: "1992. 2. 12. □□지점으로 전근되고, 휴직중이던 원고의 처인 소외 1도 같은 해 3. 1. 구리시 ◇◇초등학교의 교사로 복직을 하게 되자 원고 가족들은 모두 구리시로 거주이전하여 생활하고 있는 사실, 그런데 원고가 같은 해 4. 23. 이 사건 아파트를 소외 2에게 양도하자" -/
  f4 : w.transfer = some 19920423
  /-- [s7] 원문: "이 사건 아파트를 소외 2에게 양도하자" -/
  f5 : w.subject = .house
  /-- [s7] 원문: "이 사건 아파트를 소외 2에게 양도하자" -/
  f6 : w.apartment = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "'근무상의 형편으로 세대 전원이 다른 시로 퇴거하는 경우'에 해당한다고 봄이 상당하다" -/
  a1 : w.unavoidable

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Excused w := by
  exact Or.inl ⟨by simp [Off, hf.f2, hf.f4], Or.inl ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467
    acquired := some 19891119
    transfer := some 19920423
    apartment := true
    unavoidable := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C96Nu16391
