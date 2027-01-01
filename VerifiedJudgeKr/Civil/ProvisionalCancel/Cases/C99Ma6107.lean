import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 2001-01-29 선고 99마6107 (간접강제)

원문: precedent-kr `민사/대법원/대법원_2001-01-29_99마6107.md` (sha256 `9d7cf530a289734a…`).
문장 대장: `docs/prov288/ledger/99마6107.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C99Ma6107

namespace I1

/-!
## 쟁점 99마6107-1 — 보정용

법원의 결론: 집행기간 2주를 넘겼다
[s9] 원문: "이 사건 간접강제 신청은 집행기간을 넘긴 것으로서 부적법하다"

이 판결이 스스로 세운 법리로 증명함: exec_start_continuing
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "내용의 가처분결정을 내렸고" -/
  f1 : w.basis = some .order
  /-- [s9] 원문: "공휴일을 제외한 20일의 기간 동안 그 영업시간 내에 한하여 신청인들 또는 그 대리인에게 그 판시의 장부 및 서류를 열람·등사하게 하도록 명하는 내용의 가처분결정을 내렸고" -/
  f2 : w.duty = some .continuing
  /-- [s9] 원문: "14일이 지난 같은 달 23일에야 이 사건 간접강제 신청을 하였음" -/
  f4 : w.execOn = some 19990323
  /-- [s9] 원문: "신청인들은 같은 달 24일 위 가처분결정 정본을 송달받은 다음" -/
  f5 : w.notified = some 19990224

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "재항고인은 1999. 3. 2.부터 작위의무를 성실히 이행하지 않는 태도를 보이므로 신청인들로서는 간접강제가 필요하다고 보이는 그 시점부터" -/
  a1 : w.needFrom = some 19990302

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ExecLate w := by
  refine ⟨hf.f1, 19990302, 19990323, ?_, hf.f4, by decide⟩
  simp only [ExecStarts, hf.f2]
  exact ⟨ha.a1, _, hf.f5, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .order
    duty := some .continuing
    needFrom := some 19990302
    execOn := some 19990323
    notified := some 19990224 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C99Ma6107
