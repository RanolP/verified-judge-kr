import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1997-05-09 선고 97누3873 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1997-05-09_97누3873.md` (sha256 `37b66c0086fccd7d…`).
문장 대장: `docs/devcharge5/ledger/97누3873.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C97Nu3873

namespace I1

/-!
## 쟁점 97누3873-1 — 보정용

법원의 결론: 개발부담금 부과 대상 사업의 요건을 갖추지 못했다(또는 부과 대상에서 빠진다)
[s8] 원문: "이 사건 토지에 관하여는 개발사업이 있었다고 볼 수 없고"

**미증명** (rule_gap): 법원은 토지 개발행위가 없는 건축은 지목변경 사업(구 제10호)이 아니라고 했다. 이 법리는 98두18619 전원합의체 판결로 폐기됐다. 규칙은 폐기된 법리를 담지 않으므로 이 결론은 증명하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "개발이익환수에관한법률 제5조 제1항 제10호" -/
  f1 : w.kind = some .landCategory
  /-- [s8] 원문: "이 사건 주유소 건물 등을 건축함에 있어" -/
  f2 : w.built = some true
  /-- [s8] 원문: "별도의 절토·성토·정지 등의 행위를 할 필요가 없이 위 건물 등을 건축하였을 뿐이므로" -/
  f3 : w.landWork = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .landCategory
    built := some true
    landWork := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C97Nu3873
