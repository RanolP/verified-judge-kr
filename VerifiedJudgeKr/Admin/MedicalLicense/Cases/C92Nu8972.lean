import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 1992-11-24 선고 92누8972 (의사면허정지처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1992-11-24_92누8972.md` (sha256 `69326434fc15fa97…`).
문장 대장: `docs/med66/ledger/92누8972.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C92Nu8972

namespace I1

/-!
## 쟁점 92누8972-1 — 검증용(사후 검증)

법원의 결론: 규칙 밖의 쟁점에 대한 결론(처분 권한, 소의 이익, 절차 등)
[s9] 원문: "행정소송법 제18조 제3항 제1호 소정의 동종사건에 해당한다고 할 수 없다"

**미증명** (rule_gap): 행정심판전치주의와 동종사건(행정소송법 제18조 제3항 제1호)은 규칙이 다루지 않는다. 대법원은 의료법 위반과 재량권에 관한 상고이유는 판단하지 않고 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "그 후 같은 해 6. 11. 원고와 위 소외 2는 피고로부터 각 1개월 간의 의사면허자격정지처분을 받았음" -/
  f1 : w.dispDate = some 19900611
  /-- [s8] 원문: "1990. 5. 20. 우측전박부에 동맥절단상을 입고 지혈조치만을 받은 채 같은 날 03:50경 원고가 응급실 당직의사(인턴)로 근무하고 있던 위생병원 응급실에 후송되어 오자" -/
  f2 : w.actDate = some 19900520
  /-- [s8] 원문: "원고는 당시 위 병원의 정형외과 당직의사 2명 모두가 수술중이어서 즉시 위 소외 1에 대한 수술을 할 수가 없음을 알리고 인근 부국병원에 전원조치하였고" -/
  f3 : w.actor = some .self

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 19900611
    actDate := some 19900520
    actor := some .self }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MedicalLicense.Cases.C92Nu8972
