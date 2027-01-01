import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1997-01-21 선고 96누8901 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-01-21_96누8901.md` (sha256 `128748c88fb590c4…`).
문장 대장: `docs/pit88/ledger/96누8901.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C96Nu8901

namespace I1

/-!
## 쟁점 96누8901-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s13] 원문: "무효인 이 사건 임야의 양도행위에 대하여 양도소득세를 부과한 이 사건 처분이 위법하다고 판단한 것은 정당"

이 판결이 스스로 세운 법리로 증명함: clan_void_kept, void_contract
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고 종중의 이사장이던 소외인이 이 사건 임야를 양도함에 있어 종중총회의 결의 등 원고 종중의 규약에 따른 적법한 절차를 거치지 아니하였다" -/
  f1 : w.voidCause = some .clanNoResolution

theorem holding (w : World) (hf : Findings w) : ¬ Transfer w := by
  exact fun h => h.2.2.1 (Or.inl hf.f1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    voidCause := some .clanNoResolution }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C96Nu8901
