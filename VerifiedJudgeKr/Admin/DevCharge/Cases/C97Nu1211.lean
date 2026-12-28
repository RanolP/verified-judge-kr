import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1999-09-21 선고 97누1211 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1999-09-21_97누1211.md` (sha256 `bca174e96a16fd01…`).
문장 대장: `docs/devcharge5/ledger/97누1211.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C97Nu1211

namespace I1

/-!
## 쟁점 97누1211-1 — 보정용

법원의 결론: 부과기간·예정통지 규정을 어겼다는 것만으로 위법하지 않다
[s14] 원문: "이 사건 처분이 법 제14조 제1항의 규정과 조세법률주의와 신뢰의 원칙에 위반된 것으로서 위법하다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: directory_period
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 개발사업의 부과종료시점인 1993. 12. 21.부터 3월이 경과한 후에 이 사건 처분을 하였다" -/
  f1 : w.lateUnder14 = some true
  /-- [s16] 원문: "1994. 3. 21.부터 기산하여 5년이 경과하기 전에 이 사건 처분을 하였음이 명백하므로" -/
  f2 : w.over5Years = some false

theorem holding (w : World) (hf : Findings w) : DirectoryBreachOnly w := by
  refine ⟨Or.inl hf.f1, fun b => ?_⟩
  have h := b.2.2.1
  rw [hf.f2] at h
  cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lateUnder14 := some true
    over5Years := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C97Nu1211
