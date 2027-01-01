import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2005-10-28 선고 2004두9494 (증여세및양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-10-28_2004두9494.md` (sha256 `c4360438436a6729…`).
원심: 서울고등법원 2004-07-29 선고 2001누13982, precedent-kr `일반행정/하급심/서울고등법원_2004-07-29_2001누13982.md` (sha256 `ede73307bdef2a92…`).
문장 대장: `docs/pit104/ledger/2004두9494.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C2004Du9494

namespace I1

/-!
## 쟁점 2004두9494-1 — 보정용

법원의 결론: 처분이 적용한 세율 구분의 요건을 갖췄다(적법)
[s12] 원문: "원심의 위와 같은 판단은 옳고"

이 판결이 스스로 세운 법리로 증명함: title_left_behind
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "분할1토지 중 나머지 부분 및 그 지상건물은 1994. 9. 13. 국가에 수용된 사실" -/
  f1 : w.transferDate = some 19940913
  /-- [s11] 원문: "분할1토지 중 나머지 부분 및 그 지상건물은 1994. 9. 13. 국가에 수용된 사실(위 수용부분이 이 사건 양도소득세 부과처분의 대상이다.)" -/
  f2 : w.asset = .realEstate
  /-- [s11] 원문: "이에 관한 소유권이전등기를 마치지 아니한 채 1992. 11. 12. 위 토지를" -/
  f3 : w.reg = .absent
  /-- [원심 서울고등법원 2004-07-29 선고 2001누13982 · a14] 원문: "35,293㎡ 및 그 지상건물을 미등기상태에서 양도한 것으로 보아 실지거래가액을 기준으로 양도차익을 계산하여 1994년분 양도소득세로"
  상급심에서 파기·배척되지 않음: 처분의 내용으로 원심이 '처분의 경위'에 적은 사실이다. 상고이유는 그 양도가 미등기양도자산에 해당하는지와 감면 주장의 판단유탈을 다투었을 뿐 처분이 미등기양도로 과세했다는 점은 다투지 않았고, 대법원은 상고를 기각했다. -/
  f4 : w.applied = .unregistered
  /-- [s11] 원문: "원고들은 1992. 9. 30. 소외 1과의 교환계약에 의하여 부산토지 및 그 지상건물을 취득한 다음" -/
  f5 : w.buyer = .na
  /-- [s11] 원문: "같은 날 분할2토지를 부산 강서구에게 협의매도하고, 1994. 5.경 분할1토지 중 일부를 소외 2 등에게 양도하는 등으로 소유권을 사실상 행사하여 온 사실" -/
  f6 : w.soldPartUnregistered = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "원고들 명의로 소유권이전등기를 경료할 수 있었음에도 불구하고" -/
  a1 : w.couldRegister

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Applies w ∧ ¬ UnavoidableExcepted w := by
  refine ⟨?_, fun h => h.2.2.2 ⟨ha.a1, hf.f6⟩⟩
  rw [applies_unregistered hf.f4]
  refine ⟨?_, Or.inl hf.f2, ?_, ?_⟩
  · simp [Since, hf.f1]
  · simp [Registered, hf.f3]
  · intro h
    have h1 := h.1
    rw [hf.f5] at h1
    cases h1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19940913
    asset := .realEstate
    soldPartUnregistered := some true
    couldRegister := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C2004Du9494
