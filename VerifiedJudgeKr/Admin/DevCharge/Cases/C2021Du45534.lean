import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2021-12-30 선고 2021두45534 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2021-12-30_2021두45534.md` (sha256 `55c2981d0b982cd3…`).
문장 대장: `docs/devcharge5/ledger/2021두45534.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2021Du45534

namespace I1

/-!
## 쟁점 2021두45534-1 — 보정용

법원의 결론: 처분의 상대방이 납부 의무자다
[s14] 원문: "그 승계 시까지 발생한 개발이익을 포함하여 산정한 개발부담금을 납부할 의무가 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "최초로 개발행위허가를 받은 사람으로부터 소외인 등을 거쳐 개발행위허가 명의를 이전하는 개발행위변경허가를 받고 건물을 건축하는 등 개발사업을 완료함" -/
  f1 : w.position = some .successor

theorem holding (w : World) (hf : Findings w) : LiableByPosition w := by
  exact ⟨_, hf.f1, rfl⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    position := some .successor }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2021Du45534
