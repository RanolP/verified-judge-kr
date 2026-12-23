import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1990-03-27 선고 88누4997 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-03-27_88누4997.md` (sha256 `81c394d93ec1dff9…`).
문장 대장: `docs/gift45/ledger/88누4997.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C88Nu4997

namespace I1

/-!
## 쟁점 88누4997-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s8] 원문: "더 나아가 입증을 촉구하여 위에서 본 목적 유무를 심구 확정하여 같은 법 규정의 적용여부를 결정했어야함에도 불구하고"

**미증명** (court_undetermined): 대법원은 실정법상 제약이나 제3자의 협력거부 등 부득이한 사정 때문이었을 뿐 조세회피를 꾀할 목적이 아니었음이 증명되면 규정이 적용되지 않는다고 하고, 원심이 그 목적 유무를 심리·확정하지 않았다는 이유로 파기환송했다(s7, s8). 조세회피 목적이 있었다는 판단도 없었다는 판단도 없고 증여의제 성립 여부의 결론을 내지 않았다. 등기일도 판결문에 없다(1983.5.21.은 매매계약일이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "이 사건 토지는 원래 소외 1 소유로서" -/
  f1 : w.asset = .land
  /-- [s6] 원문: "등기부상으로는 원고가 이를 매수하여 (주)만년장에 전매한 것처럼 되어 있으나" -/
  f2 : w.record = .landRegistry

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s6] 원문: "사실은 (주)우성건설이 이를 매수하여 (주)만년장에 넘겨준 것인데" -/
  a1 : w.ownerDiffers

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .land
    record := .landRegistry
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C88Nu4997
