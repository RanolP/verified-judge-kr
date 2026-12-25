import VerifiedJudgeKr.LocalTax.PropertyClass.Rules

/-!
# 대법원 2017-03-15 선고 2016두58406 (재산세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-03-15_2016두58406.md` (sha256 `81de3bfc9e08ffcc…`).
문장 대장: `docs/ltx106/ledger/2016두58406.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyClass.Cases.C2016Du58406

namespace I1

/-!
## 쟁점 2016두58406-1 — 검증용(사후 검증)

법원의 결론: 과세관청이 적용한 구분이 위법하다(파기환송은 그 방향)
[s19] 원문: "그때부터 이 사건 건축물에 관한 굴착이나 축조 등의 공사에 착수한 것으로 보아야 한다"

**미증명** (rule_gap): 다툼은 과세기준일 현재 착공했는지다. s9의 법리는 "필수 전제 작업"이면서 "신축공사를 실질적으로 실행한 것으로 볼 수 있다면" 착수로 본다고 하는데, 뒤 요건은 원자 사실로 풀리지 않는 착수 판단 그 자체라 s19를 전제로 받으면 순환이다. 규준틀 작업(s14)은 착수 여부를 정하는 어휘가 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "2011. 3. 28. 피고로부터 건축허가를 받았다" -/
  f1 : w.permitDate = some 20110328
  /-- [s16] 원문: "재산세 과세기준일인 2012. 6. 1." -/
  f2 : w.taxDate = 20120601

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    permitDate := some 20110328
    taxDate := 20120601 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyClass.Cases.C2016Du58406
