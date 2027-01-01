import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2022-09-07 선고 2019다241455 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2022-09-07_2019다241455.md` (sha256 `2b1d5075457a154d…`).
문장 대장: `docs/tort766/ledger/2019다241455.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2019Da241455

namespace I1

/-!
## 쟁점 2019다241455-1 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s27] 원문: "가혹행위 및 전역처분으로 인한 국가배상청구권의 단기 소멸시효는 그때부터 기산된다"

이 판결이 스스로 세운 법리로 증명함: void_disposition
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "원고들은 2018. 3. 13. 원고 1에 대한 불법체포, 고문, 폭행 등 가혹행위와 위법한 전역처분으로 인하여 원고들이 입은 손해에 대하여 위자료의 지급을 청구하는 이 사건 소를 제기하였다" -/
  f1 : w.claimDate = some 20180313
  /-- [s20] 원문: "전역처분은 절대적 강박 상태에서 작성된 전역지원서에 기초한 것이므로 그 하자가 중대하고 명백하여 무효’라는 이유로 청구인용판결을 선고하였고, 그 판결은 2017. 9. 23. 확정되었다" -/
  f2 : w.voidedOn = some 20170923

theorem holding (w : World) (hf : Findings w) : ShortInTime w := by
  exact ⟨20180313, hf.f1, not_done_of_unknown (n := 20170923) (fun e he => .voidDisposition _ hf.f2 he) (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20180313
    voidedOn := some 20170923 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2019Da241455
