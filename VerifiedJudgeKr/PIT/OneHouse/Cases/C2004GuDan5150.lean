import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 서울행정법원 2005-10-04 선고 2004구단5150 (양도소득세부과처분취소)

원문: precedent-kr `세무/하급심/서울행정법원_2005-10-04_2004구단5150.md` (sha256 `ff6ff83a07ff496d…`).
문장 대장: `docs/pit_onehouse/ledger/2004구단5150.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2004GuDan5150

namespace I1

/-!
## 쟁점 2004구단5150-1 — 옛 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s53] 원문: "소득세법 시행령 제154조 제1항 소정의 1세대 1주택의 양도에 따른 비과세소득에 해당한다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m14] 원문: "구 소득세법 시행령(2003. 6. 30. 대통령령 제18044호로 개정되기 전의 것) 제154조 제1항" -/
  f1 : w.decreeBefore = some 18044
  /-- [s9] 원문: "1998. 1. 14. 서울 송파구 잠실동 101-1 우성아파트 2동 503호 96.65㎡(이하 ‘이 사건 아파트’라 한다)를 각 취득하여 보유하고 있던 중" -/
  f2 : w.subject = .house
  /-- [s9] 원문: "1998. 1. 14. 서울 송파구 잠실동 101-1 우성아파트 2동 503호 96.65㎡(이하 ‘이 사건 아파트’라 한다)를 각 취득하여" -/
  f3 : w.acquired = some 19980114
  /-- [s10] 원문: "원고는 2003. 6. 18.에 이르러 이 사건 아파트를 최미애에게 5억 원에 양도한 후" -/
  f4 : w.transfer = some 20030618
  /-- [s9] 원문: "원고는 1991. 12. 24. 서울 송파구 잠실동 22 잠실주공아파트 284동 103호 65.72㎠(이하 ‘이 사건 재건축아파트’라 한다)를, 1998. 1. 14. 서울 송파구 잠실동 101-1 우성아파트 2동 503호 96.65㎡(이하 ‘이 사건 아파트’라 한다)를 각 취득하여 보유하고 있던 중 이 사건 재건축아파트에 대하여 재건축이 시행되어 2003. 2. 8. 사업계획승인이 났다" -/
  f5 : w.others = [{ kind := .building, acquired := some 19911224, disposed := some 20040518, approval := some 20030208 }]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s51] 원문: "비록 이 사건 재건축아파트에 대하여 사업계획승인이 난 이후 건물이 아직 멸실되지 아니한 상태라 하더라도 원고로서는 사업계획승인에 따라 이 사건 재건축아파트가 변환된 분양권만을 소유하고 있는 것으로 봄이 더 타당하다" -/
  a1 : ¬ w.dwelling { kind := .building, acquired := some 19911224, disposed := some 20040518, approval := some 20030208 }

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : OneHouse w := by
  refine ⟨by simp [SubjectOk, hf.f2], Or.inl ?_, 20030618, ?_, ?_⟩
  · intro o ho hc
    simp [hf.f5] at ho
    subst ho
    exact ha.a1 (by simpa [IsHouse] using hc.2.1)
  · exact Or.inl ⟨hf.f4, Or.inl (by simp [hf.f2])⟩
  · simp [PeriodBy, On, Off, ResArea, HoldBy, plusYears, hf.f1, hf.f3, hf.f4]
    exact Or.inl ⟨19980114, Or.inl rfl, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 18044
    acquired := some 19980114
    transfer := some 20030618
    others := [{ kind := .building, acquired := some 19911224, disposed := some 20040518, approval := some 20030208 }]
    dwelling := fun _ => False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2004GuDan5150
