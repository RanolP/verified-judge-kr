import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 부산지방법원 2021-08-27 선고 2020나62921 (손해배상(기))

원문: precedent-kr `민사/하급심/부산지방법원_2021-08-27_2020나62921.md` (sha256 `4c70f7f18b04fdbb…`).
문장 대장: `docs/sale573/ledger/2020나62921.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C2020Na62921

namespace I1

/-!
## 쟁점 2020나62921-1 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s34] 원문: "원고는 권리행사기간을 준수하였다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "공사대금 4억 9,940만 원(부가가치세 포함)으로 정하여 리모델링 및 인테리어 공사(이하 ‘이 사건 공사’라 한다) 계약을 체결하였다" -/
  f1 : w.basis = some .work
  /-- [s16] 원문: "피고는 2015. 3. 20.경 이 사건 공사를 완성하였고, 원고는 이 사건 건물을 인도받아" -/
  f2 : w.delivered.notBefore = some 20150301
  /-- [s18] 원문: "2015. 4. 15.경부터 2015. 10. 22.경까지 여러 차례에 걸쳐 피고에게 지속적으로 하자보수를 요청하였고" -/
  f3 : w.demanded.by_ = some 20151022
  /-- [s19] 원문: "원고는 2018. 4. 5. 이 사건 소를 제기하였다" -/
  f4 : w.sued = onDay 20180405
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.destroyed = none

theorem holding (w : World) (hf : Findings w) : Timely w := by
  refine ⟨fun _ => Or.inr hf.f5, 20150301, 20151022, 12, ?_, by decide, Or.inl hf.f3, ?_, by decide⟩
  · simp [StartFrom, hf.f1, hf.f2]
  · simp [AtLeast, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .work
    delivered := ⟨some 20150301, none⟩
    demanded := ⟨none, some 20151022⟩
    sued := onDay 20180405 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C2020Na62921
