import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2022-04-14 선고 2021다303134 (도메인이름이전청구권부존재확인·손해배상(지))

원문: precedent-kr `민사/대법원/대법원_2022-04-14_2021다303134_303141.md` (sha256 `53f129742849750a…`).
문장 대장: `docs/copyright/ledger/2021다303134.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2021Da303134

namespace I1

/-!
## 쟁점 2021다303134-1 — 검증용(사후 검증)

법원의 결론: 침해(유죄·책임 인정 방향)
[s17] 원문: "원심판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: key_is_not_license
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "사용자가 별도의 라이선스 구입 없이 원고로부터 제품키만을 구입하여" -/
  f1 : w.usersBoughtOnlyKeys
  /-- [s13] 원문: "피고 사이트로부터 Windows 10 Pro 또는 Home 프로그램을 다운로드 받으며" -/
  f2 : w.usersDownloadedProgram
  /-- [s14] 원문: "제품키를 판매한 원고의 행위" -/
  f3 : w.soldProductKeys

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "제품키의 양도가능성" -/
  a1 : w.workUndisputed
  /-- [s10] 원문: "저작권자로부터 저작물의 이용을 허락받지 못한 사람" -/
  a2 : w.holderUndisputed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Infringes w ∧ Facilitates w := by
  exact ⟨⟨.undisputed ha.a1, .undisputed ha.a2, .downloadedProgram hf.f2, .keyOnly hf.f1⟩, .productKeySale hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    usersBoughtOnlyKeys := True
    usersDownloadedProgram := True
    soldProductKeys := True
    workUndisputed := True
    holderUndisputed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2021Da303134
