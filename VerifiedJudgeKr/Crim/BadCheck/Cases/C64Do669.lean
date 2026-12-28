import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1965-02-23 선고 64도669 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1965-02-23_64도669.md` (sha256 `d49a95247c5a1a38…`).
문장 대장: `docs/badcheck2/ledger/64도669.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C64Do669

namespace I1

/-!
## 쟁점 64도669-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s7] 원문: "피고인들이 본건수표를 각각 발행한때에 그 수표가 이미 거래정지된때가 아니면 부정수표법제4조제1항, 제3항, 제2조제2호 위반의 범죄가 성립될수 없을뿐더러"

**미증명** (vocab_gap): 적용 법조가 1961년 법의 제2조 제2호(거래정지처분을 받은 후 발행)·제4조인데, 적용 법조 어휘의 옛 법 항목은 제2조 제4호(예금부족)뿐이다. 새 법의 제2조 제1항으로 적으면 행위 당시 시행 전이라는 다른 이유로 불성립이 나오므로 적지 않았다. 일반사면도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "1963. 9. 30" -/
  f1 : w.actDate = some 19630930
  /-- [s6] 원문: "1963.11.22에 예금부족으로 거래은행이던 중소기업은행 광주지점으로부터 거래정지당한 사실" -/
  f2 : w.suspendedOn = some 19631122

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 19630930
    suspendedOn := some 19631122 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C64Do669
