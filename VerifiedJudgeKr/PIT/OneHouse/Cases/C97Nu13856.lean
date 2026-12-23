import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1998-04-14 선고 97누13856 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-04-14_97누13856.md` (sha256 `34d23002efb98520…`).
문장 대장: `docs/pit_onehouse/ledger/97누13856.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C97Nu13856

namespace I1

/-!
## 쟁점 97누13856-1 — 옛 hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s11] 원문: "이 사건 토지양도의 비과세 대상 여부에 관하여 심리를 다하지 아니한 위법이 있다고 할 것이다"

**미증명** (court_undetermined): 대법원은 환지 전체(권리면적+증평면적)가 1세대 1주택 부수토지의 양도로서 시행령 제15조 제9항의 면적 범위 내에서는 비과세되어야 한다고만 하고, 그 범위 안인지는 심리 미진으로 파기환송했다. 증평면적 부분의 비과세 여부 결론은 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것)" -/
  f2 : w.decreeBefore = some 14467
  /-- [s7] 원문: "1990. 12. 6. 서울특별시에 청산금 23,875,300원을 납부하고, 같은 해 12. 17. 이 사건 토지 전부를 양도한 사실" -/
  f3 : w.transfer = some 19901217
  /-- [s7] 원문: "1990. 12. 6. 서울특별시에 청산금 23,875,300원을 납부하고, 같은 해 12. 17. 이 사건 토지 전부를 양도한 사실" -/
  f4 : w.subject = .land

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467
    transfer := some 19901217
    subject := .land }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C97Nu13856
