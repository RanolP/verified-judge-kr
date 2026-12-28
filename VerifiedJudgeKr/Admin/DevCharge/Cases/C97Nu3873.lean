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

법원의 결론: 개발부담금 부과 대상이 아니다
[s8] 원문: "이 사건 토지에 관하여는 개발사업이 있었다고 볼 수 없고"

**미증명** (rule_gap): 법원은 지목변경 사업(구 제10호)에도 절토·성토·정지 등 토지에 대한 개발행위가 있어야 한다고 보아 대상이 아니라고 했다. 규칙의 지목변경 사업은 98두18619에 따라 물리적 개발행위를 묻지 않으므로 landWork가 없다는 사실로는 ¬ KindMet이 나오지 않는다. "이미 대지로 사용되어 오던" 토지라는 인정은 있으나 주유소 건축으로 지목이 바뀌지 않았다고는 말하지 않아 categoryChanged도 옮길 수 없다. 형질변경 사업으로 보더라도 요건을 갖추지 못한다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "개발이익환수에관한법률 제5조 제1항 제10호" -/
  f1 : w.kind = some .landCategory
  /-- [s8] 원문: "이 사건 주유소 건물 등을 건축함에 있어" -/
  f2 : w.built = some true
  /-- [s8] 원문: "별도의 절토·성토·정지 등의 행위를 할 필요가 없이 위 건물 등을 건축하였을 뿐이므로" -/
  f3 : w.landWork = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ KindMet { w with kind := some .landForming } := by
  simp [KindMet, hf.f3]

#assert_no_extra_axioms partial_holding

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
