import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2000-10-24 선고 99다10813 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2000-10-24_99다10813.md` (sha256 `814a7b05027d65f3…`).
문장 대장: `docs/copyright/ledger/99다10813.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C99Da10813

namespace I1

/-!
## 쟁점 99다10813-1 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s10] 원문: "원심의 이와 같은 사실인정과 판단은 옳고"
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "공통의 역사적 사실을 소재로 하고 있는 데서 오는 결과일 뿐이고" -/
  a1 : w.sharedPartsCommonplace
  /-- [s9] 원문: "등장인물의 수나 성격이 훨씬 다양하고 사건의 전개방식도 더 복잡하며 이야기의 구성이나 인물의 심리묘사 등도 보다 치밀하고, 극 전체의 완성도, 분위기 및 기법 등에 상당한 차이가 있는 점" -/
  a2 : w.distinctivePartsDiffer

theorem holding (w : World) (ha : Assessments w) : ∀ a, NotInfringes w a := by
  exact fun _ => .notSimilar (.onlyCommonShared ha.a1 ha.a2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    sharedPartsCommonplace := True
    distinctivePartsDiffer := True }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C99Da10813
