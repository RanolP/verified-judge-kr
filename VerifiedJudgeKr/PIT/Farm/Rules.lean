import VerifiedJudgeKr.Basic

/-!
# 자경농지 양도소득세 비과세·감면 (명제 규칙)

구 소득세법 제5조 제6호 (라)목·(차)목과 시행령 제14조, 구 법인세법 제59조의3 제1항 제4호,
구 조세감면규제법 제55조와 시행령 제54조, 조세특례제한법 제69조와 시행령 제66조.

조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는 `data/statutes/`의 `index.tsv`와
`docs/farm69/rules.json`에, 개정 이력은 `docs/farm69/versions.md`에 있다. 각 정의 옆에 조문 위치와
공포번호·부칙 적용례를 적는다. 구 조세감면규제법은 법령 저장소에 원문이 없어
이 영역 판결문이 인용한 문언만 옮겼다(정의마다 `[판결문 인용]`으로 표시).
구 법인세법 제59조의3은 현행 파일에는 없지만 법령 저장소의 이력(`kr/법인세법/법률.md`, 법률 제3577호 판 등)에 원문이 있다.
`cit59`의 정의는 판결문 인용을 옮긴 것이고 제1항 제4호의 문언(8년 이상 계속하여 당해 법인이 경작)은 그 판과 맞는다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 날짜, 누가 언제부터 언제까지 경작했는지, 어디에 살았는지, 면적 등.
2. **평가적 원시 술어**(`World`의 `Prop` 필드와 `docs/farm69/rules.json`의 `evaluative` 목록):
   일시적 휴경, 상시 종사, 경작상의 필요처럼 원자 사실로 풀지 못한 판단.
   판례 파일에서는 `Assessments`(법원의 판단을 전제로 받음)에만 쓸 수 있다.
3. **법령 규칙**(이 파일의 `def`): 조문을 옮긴 명제. 판례 법리에서 온 부분은 `[법리]`로 표시하고
   출처 판결을 `docs/farm69/rules.json`의 `doctrines`에 적는다.

본문 요건은 `Requisite w`, 시행령의 제외 사유는 `Excluded w`, 제외 사유의 단서는 `Relieved w`로 따로 둔다.
비과세·감면 대상이라는 결론 전체는 `Exempt w`(본문 요건을 갖추고 제외 사유에 해당하지 않는다)다.
판례 파일(`PIT/Farm/Cases/`)은 `Exempt w`, `Requisite w`(본문 요건만), `¬ Requisite w`, `Excluded w` 가운데 하나를 증명한다.
사람 검토 전이다.

## 날짜 적는 법

날짜는 `YYYYMMDD`. 판결문이 달까지만 적으면 일을 `00`으로, 해까지만 적으면 월·일을 `0000`으로 적는다
(예: "1982. 12." → `19821200`). 다만 그렇게 적으면 증명하려는 결론에 유리해지는 자리에는 불리한 쪽 끝값을 적는다.
예: `Years`를 증명하는데 경작의 시작이 "1975년 봄경"이면 그 범위의 끝(`19750531`)을 적어 기간을 길게 잡지 않는다.
`¬ Years`를 증명하는데 시작이 "1986년부터"이면 `19860000`을 적어 기간을 짧게 잡지 않는다.
-/

namespace VJK.PIT.Farm

/-! ## 원자 사실의 어휘 -/

/-- 법원이 적용한 비과세·감면 조문(판결문이 적용 조문으로 적은 것). -/
inductive Basis
  /-- 구 소득세법 제5조 제6호 (라)목(법률 제2705호, 1975. 1. 1.~1993. 12. 31. 양도분). 자경농지 비과세. -/
  | pit5d
  /-- 구 소득세법 제5조 제6호 (차)목(법률 제2932호 신설). 농지의 대토 비과세. -/
  | pit5swap
  /-- 구 법인세법 제59조의3 제1항 제4호. 법인이 8년 이상 경작한 토지의 특별부가세 비과세. [판결문 인용] -/
  | cit59
  /-- 구 조세감면규제법 제55조(1994. 1. 1.~1998. 12. 31. 양도분). 자경농지 양도소득세 면제. [판결문 인용] -/
  | rsta55
  /-- 조세특례제한법 제69조(법률 제5584호, 1999. 1. 1. 이후 양도분). 자경농지 면제·감면. -/
  | stta69
  deriving Repr, DecidableEq

/-- 경작한 사람(양도자와의 관계). 누가 경작했는지는 사실이다. -/
inductive Tiller
  /-- 양도자 자신이 경작했다(법인·종중·사찰이면 그 단체가 직접 경작했다). -/
  | owner
  /-- 양도자가 다른 사람을 고용해(품삯을 주고) 경작하게 했다. 그 경작이 양도자의 책임과 계산 아래 이루어졌는지는
  평가이므로 `World.ownAccount`로 따로 받는다. -/
  | hired
  /-- 양도자와 생계나 세대를 같이하는 가족이 경작했다. -/
  | household
  /-- 양도자가 종중이고, 위토인 그 토지를 종중원이 경작했다. -/
  | clanMember
  /-- 피상속인이 취득하여 경작했다(상속 전 기간). -/
  | decedent
  /-- 양도자가 토지를 관리하게 하고 그 대가로 그 사람이 농작물을 가꾸게 했다. -/
  | caretaker
  /-- 그 밖의 사람이 경작했다(임차인, 무단 경작자 등). -/
  | other
  /-- 농지로 경작되었으나 누가 경작했는지는 인정되지 않았다. -/
  | unknown
  deriving Repr, DecidableEq

/-- 경작 기간 동안 양도자(피상속인 경작 기간이면 피상속인)가 살던 곳과 농지의 위치 관계. -/
inductive Home
  /-- 농지가 소재하는 시·구·읍·면(조감령·조특령에서는 시·군·구) 안. -/
  | same
  /-- 그와 연접한 시·구·읍·면(시·군·구) 안. -/
  | adjacent
  /-- 경작 개시 당시에는 위 둘 가운데 하나였으나 행정구역 개편 등으로 해당하지 않게 된 지역. -/
  | formerlyAdjacent
  /-- 위 어느 것도 아니고, 농지에서 직선거리 `n`km 떨어진 곳. -/
  | km (n : Nat)
  /-- 위 어느 것도 아닌 곳(거리는 인정되지 않음). -/
  | elsewhere
  /-- 어디에 살았는지 인정되지 않았다. -/
  | unknown
  deriving Repr, DecidableEq

/-- 경작 사실 하나: 누가, 언제부터 언제까지, 어디에 살면서. -/
structure Spell where
  tiller : Tiller
  /-- 경작을 시작한 날. -/
  start : Date
  /-- 경작을 마친 날(양도할 때까지 경작했으면 양도일 또는 매매계약일). -/
  stop : Date
  home : Home := .unknown
  deriving Repr, DecidableEq

/-- 양도일 현재 농지가 있는 곳의 행정구역 종류. -/
inductive Locale
  /-- 특별시·직할시(광역시)·시에 있다. 도농복합시의 읍·면이나 광역시의 군이라고 인정된 경우에는 아래 값을 쓴다. -/
  | city
  /-- 도농복합형태 시의 읍·면 지역. -/
  | cityTownship
  /-- 광역시의 군 지역. -/
  | metroCounty
  /-- 그 밖(도의 군 지역). -/
  | county
  deriving Repr, DecidableEq

/-- 환지처분 전에 있었던 환지 관련 처분 하나와 그 날. -/
inductive ReplotAct
  /-- 농지 외의 토지로 환지예정지를 지정했다. -/
  | designated (d : Date)
  /-- 환지계획의 변경을 인가했다. -/
  | planAmended (d : Date)
  deriving Repr, DecidableEq

/-- 한 필지의 양도에 관한 사실과, 원자 사실로 풀지 못한 평가적 판단. -/
structure World where
  -- 적용 조문과 버전을 정하는 사실
  -- 법원이 적용한 비과세·감면 조문.
  basis : Basis
  -- 판결문이 자경농지 요건을 정한 시행령 조항(소득세법 시행령 제14조, 조감령 제54조, 조특령 제66조)을
  -- "대통령령 제n호로 개정되기 전의 것"이라고 적은 n. 표기가 없으면 none.
  decreeBefore : Option Nat
  -- 양도일(수용이면 수용일). 판결문에 없으면 none.
  transferDate : Option Date
  -- 경작
  -- 양도자가 (등기와 상관없이 사실상) 취득한 때부터 양도할 때까지 사이에 법원이 인정한 경작 사실.
  -- 서로 겹치지 않게 적는다. 피상속인의 경작은 tiller := .decedent로 적는다.
  spells : List Spell
  -- 양도일 현재의 농지
  -- 양도일 현재 실제로 경작에 사용되고 있었다(지목과 상관없다).
  tilledAtTransfer : Option Bool
  -- 매매계약 체결 당시 실제로 경작에 사용되고 있었다.
  tilledAtContract : Option Bool
  -- 양도일 전에 매매계약조건에 따라 매수자가 형질변경, 건축착공 등을 했다(조특령 제66조 제5항 제1호).
  buyerAltered : Bool
  -- 환지로 농지에 해당하지 않게 된(지목이 대지 등으로 바뀐) 토지의 환지처분일(환지처분은 공고로 한다).
  replotDate : Option Date
  -- 농지세(2001년부터 농업소득세)가 부과되었거나 납부되었다.
  farmTaxPaid : Bool
  -- 제외 사유의 사실
  -- 양도일 현재 농지가 있는 곳.
  locale : Option Locale
  -- 주거지역·상업지역·공업지역에 편입된 날(법원이 편입일로 인정한 날짜). 편입일이 다투어진 사건에서는
  -- 용도지역을 정한 도시계획결정(이에 갈음하는 실시계획 승인 포함)이 고시된 날을 적는다([법리] 96누18434, 2003두4034).
  zonedOn : Option Date
  -- 환지처분 전에 농지 외의 토지로 환지예정지가 (처음) 지정된 날.
  provisional : Option Date
  -- 환지처분 전의 환지 관련 처분을 법원이 인정한 대로 모두 적은 것(어느 것이 "지정일"인지는 `FirstDesignated`가 정한다).
  replotActs : List ReplotAct := []
  -- 그 토지가 속한 개발사업지역이 (예정지구 등으로) 처음 지정·고시된 날.
  projectDesignated : Option Date
  -- 그 양도에 대한 세액이 처음 결정(부과처분)된 날. 조감령 제14869호 부칙 제3조 단서에만 쓴다.
  firstAssessed : Option Date
  -- 대토((차)목)
  -- 새로 취득한 토지의 취득일.
  newAcquired : Option Date
  -- 양도한 농지와 새로 취득한 농지의 면적(㎡).
  oldArea : Option Nat
  newArea : Option Nat
  -- 양도한 농지와 새로 취득한 농지의 가액(원).
  oldValue : Option Int
  newValue : Option Int
  -- 새로 취득한 토지가 실제로 경작에 사용되는 토지다.
  newTilled : Option Bool
  -- 종전 농지를 되팔아 양도차익을 얻으려고 취득하여 짧은 기간 안에 팔았다(취득 목적과 보유 경위에 관한 인정).
  boughtToResell : Option Bool
  -- 평가적 원시 술어
  -- [평가][법리] `Tiller.hired`로 적은 고용 경작이 양도자의 책임과 계산 아래 이루어졌다. 86누204, 90누1168, 90누6064, 94누996.
  ownAccount : Prop
  -- [평가][법리] 양도일 현재 경작되지 않았으나 일시적 휴경 상태였다(농경 장애 원인이 없어지면 다시 농경지로 쓸 수 있었다). 97누706.
  temporaryFallow : Prop
  -- [평가] 거주자가 그 소유 농지에서 농작물 경작·다년생 식물 재배에 상시 종사했다(조특령 제66조 제12항, 현행 제13항 제1호).
  fullTime : Prop
  -- [평가] 농작업의 2분의 1 이상을 자기의 노동력으로 했다(같은 항, 현행 제13항 제2호).
  halfOwnLabor : Prop
  -- [평가] 경작상의 필요에 의하여 대토했다(구 소득세법 시행령 제14조 제7항).
  farmingNeed : Prop
  -- [평가] 환지예정지의 당초 지정일을 쓰지 않을 특별한 사정이 있다(2005두3899의 "특별한 사정이 없는 한").
  designationSpecial : Prop
  -- [평가][법리] 자경할 목적으로 새 토지를 취득했다. 90누639, 91누1806.
  intendsToTill : Prop
  -- 아래 여섯은 조특령 제66조 제4항 제1호 단서(가목·나목·다목)의 요건을 조문 구조대로 나눈 것이다.
  -- [평가] 토지가 대규모개발사업지역(토지소유자 1천명 이상이거나 사업시행면적이 부령 규모 이상인 개발사업의,
  -- 사업인정고시일이 같은 하나의 사업시행지역) 안에 있다(가목·다목).
  largeProject : Prop
  -- [평가] 그 개발사업의 시행으로 인하여 주거지역·상업지역·공업지역에 편입되었다(가목·나목).
  zonedByProject : Prop
  -- [평가] 사업시행자의 단계적 사업시행 또는 보상지연으로 편입일부터 3년이 지났다(가목·다목).
  phasedOrDelayed : Prop
  -- [평가] 사업시행자가 국가, 지방자치단체, 그 밖에 부령으로 정하는 공공기관인 개발사업지역 안에 있다(나목).
  publicDeveloper : Prop
  -- [평가] 기획재정부령으로 정하는 부득이한 사유에 해당한다(나목).
  unavoidable : Prop
  -- [평가] 편입된 후 3년 이내에 대규모개발사업이 시행되었다(다목).
  projectWithinThree : Prop
  -- [평가] 거주지에서 농지까지 `n`km가 「농지임대차관리법 시행령」 제23조 제2항 제2호의 거리 안이다
  -- (소득세법 시행령 제13802호부터). 그 영의 원문을 확인하지 못해 거리를 숫자로 옮기지 않았다.
  leaseDistance : Nat → Prop

/-! ## 양도일과 조문 버전

부칙 적용례는 대부분 "시행 후 최초로 양도하는 분부터"이므로 양도일로 버전을 고른다. 선고일은 쓰지 않는다.
시행령 개정의 시행일과 적용 시작일이 같은 곳에서는 cit52와 같이(docs/handoff.md, 2026-12-18 결정) 판결문에
"대통령령 제n호로 개정되기 전의 것" 표기가 있으면 그 공포번호로, 없으면 양도일로 고른다(`VersionOn`, `VersionOff`).
그 표기는 n 바로 앞의 판본을 가리키는 것으로 읽는다. 부칙이 적용 시작일을 따로 늦춘 규정(편입 제외 등)과
법률 개정은 양도일로만 고른다. -/

/-- 양도일이 `d` 이후다. -/
def TransferFrom (w : World) (d : Date) : Prop := ∃ t, w.transferDate = some t ∧ d ≤ t

/-- 양도일이 `d` 전이다. -/
def TransferBefore (w : World) (d : Date) : Prop := ∃ t, w.transferDate = some t ∧ t < d

/-- 판결문 표기상 시행령이 개정 `n`(대통령령 공포번호) 전의 것이다. -/
def DecreeLacks (w : World) (n : Nat) : Prop := ∃ m, w.decreeBefore = some m ∧ m ≤ n

/-- 시행령 개정 `n`(양도일 `d` 이후 양도분부터 적용)이 이 사건에 적용된다. -/
def VersionOn (w : World) (n : Nat) (d : Date) : Prop :=
  match w.decreeBefore with
  | some m => n < m
  | none => TransferFrom w d

/-- 시행령 개정 `n`(양도일 `d` 이후 양도분부터 적용)이 이 사건에 적용되지 않는다. -/
def VersionOff (w : World) (n : Nat) (d : Date) : Prop :=
  match w.decreeBefore with
  | some m => m ≤ n
  | none => TransferBefore w d

/-! ## 경작 기간 -/

/-- 날짜를 달 수로 바꾼다(연 × 12 + 월). -/
def ym (d : Date) : Nat := d / 10000 * 12 + d / 100 % 100

/-- 경작 사실 하나의 기간(꽉 찬 달 수). 끝 날의 일이 시작 날의 일보다 앞서면 한 달을 뺀다. -/
def Spell.months (s : Spell) : Nat :=
  ym s.stop - ym s.start - (if s.stop % 100 < s.start % 100 then 1 else 0)

/-- 경작 사실 여럿의 기간 합(달 수). -/
def total : List Spell → Nat
  | [] => 0
  | s :: l => s.months + total l

/-- 구 소득세법 시행령 제14조 제3항의 재촌 요건("8년 이상 농지소재지에 거주하면서")이 아직 없다.
대통령령 제13194호(1991. 1. 1. 시행), 부칙 제3조: 1991. 1. 1. 이후 최초로 양도하는 분부터 적용. -/
def ResidenceOff (w : World) : Prop := VersionOff w 13194 19910101

/-- `pit5d`의 1992년 양도분: 농지로부터 20km 이내를 인정한다(대통령령 제13540호, 부칙 제5조 제1항, 제13802호 부칙 제3조).
판본 표기가 있어도 양도일이 있으면 1992. 1. 1.~12. 31.이어야 한다. -/
def Km20Era (w : World) : Prop :=
  VersionOn w 13540 19920101 ∧ VersionOff w 13802 19930101 ∧
    ¬ TransferBefore w 19920101 ∧ ¬ TransferFrom w 19930101

/-- `pit5d`의 1991년 양도분: 농지로부터 8km 이내를 인정한다(대통령령 제13194호 제14조 제8항 제3호, 1991. 1. 1. 시행,
부칙 제3조: 시행 후 최초 양도분부터). 1992. 1. 1. 이후 양도분부터는 제13540호가 20km로 바꿨다(부칙 제5조 제1항). -/
def Km8Era (w : World) : Prop :=
  VersionOn w 13194 19910101 ∧ VersionOff w 13540 19920101 ∧
    ¬ TransferBefore w 19910101 ∧ ¬ TransferFrom w 19920101

/-- `pit5d`에서 거리에 따른 재촌이 아직 없던 시기임이 드러난다(제13194호 전의 판본이거나 1990년 이전 양도). -/
def NoDistanceEra (w : World) : Prop := ResidenceOff w ∨ TransferBefore w 19910101

/-- `pit5d`의 거리 요건. 1991년 양도분은 8km, 1992년 양도분은 20km, 거리 조문이 없던 시기에는 불성립, 그 밖(1993년
이후 양도분, 시기를 알 수 없는 경우)은 `leaseDistance`라는 판단이 있어야만 참도 거짓도 말할 수 있다. -/
def Pit5dDistance (w : World) (n : Nat) : Prop :=
  (Km8Era w ∧ n ≤ 8) ∨ (Km20Era w ∧ n ≤ 20) ∨
    (¬ Km8Era w ∧ ¬ Km20Era w ∧ ¬ NoDistanceEra w ∧ w.leaseDistance n)

/-- "농지소재지에 거주하면서" 요건을 채우는 거주지.
* `pit5d`: 구 소득세법 시행령 제14조 제3항·제8항(대통령령 제13194호). 농지가 소재하는 시·구·읍·면과 연접 시·구·읍·면.
  1990. 12. 31. 이전 양도분에는 재촌 요건이 없다. 농지로부터의 거리는 1991년 양도분은 8km 이내(제13194호 제14조 제8항
  제3호), 1992년 양도분은 20km 이내(대통령령 제13540호, 부칙 제5조 제1항)도 인정한다. 제13802호(1993. 1. 1. 시행)부터는 거리를 「농지임대차관리법 시행령」 제23조 제2항 제2호에 맡기는데
  그 원문을 확인하지 못해 1993~1994년 양도분의 거리는 `leaseDistance`(판단)로 남긴다(`Pit5dDistance`).
* `pit5swap`(대통령령 제12564호 전), `cit59`: 판결문이 인용한 문언에 거주 요건이 없다. 91누1806은 조감령의 거주 요건이
  (차)목 대토에 적용되지 않는다고 했다.
* `rsta55`: 구 조감법 제55조 제1항 제1호, 조감령 제54조 제2항 [판결문 인용: 2003두12929, 2003두13076].
  제3호(농지로부터 20km 이내, 통작거리)는 대통령령 제14869호(1996. 1. 1. 시행)로 삭제되었다. 삭제 전 판본이 적용될 때만
  20km를 인정한다. 종전 해당자에게 종전 규정을 적용하게 한 경과규정(면세 경과규정)은 옮기지 않았다.
  소재·연접 시·군·구(제1호·제2호)는 판결문에 문언이 없고, 2003두13076이 개정 뒤에는 "행정구역만으로" 판단하고
  조특령이 이를 "그대로 이어받았"다고 한 데 따라 조특령 제66조와 같게 두었다.
* `stta69`: 조특령 제66조 제1항(1999~2001년은 제4항). 소재·연접 시·군·구(대통령령 제15976호),
  행정구역 개편으로 해당하지 않게 된 지역 포함(제17458호, 2002. 1. 1.), 직선거리 20km(제20620호, 2008. 2. 22.),
  30km(제26070호, 2015. 2. 3.). [법리] 1999. 1. 1. 이후 양도분에는 종전 통작거리 규정이 적용되지 않는다(2003두12929, 2003두13076). -/
def HomeOk (w : World) (h : Home) : Prop :=
  match w.basis with
  | .pit5d => ResidenceOff w ∨ h = .same ∨ h = .adjacent ∨ ∃ n, h = .km n ∧ Pit5dDistance w n
  | .pit5swap => True
  | .cit59 => True
  | .rsta55 => h = .same ∨ h = .adjacent ∨ ∃ n, h = .km n ∧ n ≤ 20 ∧ VersionOff w 14869 19960101
  | .stta69 =>
      h = .same ∨ h = .adjacent ∨ (h = .formerlyAdjacent ∧ TransferFrom w 20020101)
        ∨ ∃ n, h = .km n ∧ ((n ≤ 20 ∧ TransferFrom w 20080222) ∨ (n ≤ 30 ∧ TransferFrom w 20150203))

/-- "자기가 경작"으로 치는 경작자.
* `owner`: 조문 그대로.
* `hired`: [법리 hired_labor] (라)목의 "자기가 경작"과 (차)목의 자경에는 자기의 책임과 계산 아래 다른 사람을 고용하여 경작하는 경우도
  포함된다(86누204, 90누1168, 90누6064, 94누996; 대토는 90누639, 91누1806). "책임과 계산 아래"는 평가(`ownAccount`)다.
* `household`: [법리] 생계나 세대를 같이하는 가족으로 하여금 경작하게 한 경우도 자경이다(94누11859).
* `clanMember`: [법리] 종중 소유 위토를 종중원 일부가 경작했으면 종중이 "자기가 경작한" 것이다(94누13213).
* `caretaker`: [법리 caretaker_crop] 토지를 관리하는 대가로 다른 사람이 간작하게 한 것은 양도자의 책임과 계산 아래 고용하여
  경작한 것이 아니다(87누402).
* `decedent`: 구 소득세법 시행령 제14조 제3항 후단(피상속인이 취득하여 경작한 때부터 기산), 조특령 제66조(대통령령 제15976호)
  후단. 조특령은 제19329호(2006. 2. 9. 시행, 부칙 제10조: 시행 후 양도분)부터 조건이 붙었고 그 조건은 옮기지 않았다.
* `other`, `unknown`: [법리 burden] 토지가 농지로 이용된 사실이 인정된다고 양도자가 자경한 사실까지 추정되지는 않고, 자경 사실은
  양도자가 입증해야 한다(85누722, 87누402, 90누639, 90누6293, 92누11893, 94누996). -/
def TillerOk (w : World) : Tiller → Prop
  | .owner => True
  | .hired => (w.basis = .pit5d ∨ w.basis = .pit5swap) ∧ w.ownAccount
  | .household => w.basis = .pit5d
  | .clanMember => w.basis = .pit5d
  | .decedent => w.basis = .pit5d ∨ (w.basis = .stta69 ∧ TransferBefore w 20060209)
  | .caretaker => False
  | .other => False
  | .unknown => False

/-- 요건에 맞는 경작 사실: 경작자가 "자기"로 쳐지고, (재촌 요건이 있으면) 농지소재지에 살면서 경작했다. -/
def TillOk (w : World) (s : Spell) : Prop := TillerOk w s.tiller ∧ HomeOk w s.home

/-- 8년 이상 자기가 경작한 사실이 있다(취득한 때부터 양도할 때까지 사이의 통산).
구 소득세법 시행령 제14조 제3항 본문(대통령령 제7458호), 조감령 제54조 제1항 본문 [판결문 인용: 96누18434],
조특령 제66조 제4항 본문(1999~2001년 제1항). 법률의 "계속하여"(조특법은 법률 제7322호로 삭제)는 시행령이
"사이에 8년 이상 경작한 사실"로 풀었으므로 통산으로 옮겼다.
[법리 actual_acquisition] "취득한 때"는 등기부상의 소유일자가 아니라 사실상 취득하여 경작한 때다(84누423, 90누4082, 92누16775).
같은 기간을 두 번 세지 않도록, 더하는 경작 사실은 시간 순서로 서로 겹치지 않아야 한다(앞의 끝 ≤ 뒤의 시작).
경작 사실이 둘 이상이면 판례 파일에서 `[s₁, s₂].Sublist w.spells` 꼴의 인정사실로 적는다.
경영이양 3년·농업진흥지역 5년 특례(조특법 제69조 제1항 괄호)와 근로·사업소득이 있는 과세기간의 제외(조특령 제66조 제14항)는
옮기지 않았다. -/
def Years (w : World) : Prop :=
  ∃ l : List Spell, l.Sublist w.spells ∧ (∀ s, s ∈ l → TillOk w s) ∧
    l.Pairwise (fun a b => a.stop ≤ b.start) ∧ 96 ≤ total l

/-- 8년 이상 계속하여 경작했다(끊기지 않은 경작 사실 하나가 8년 이상).
구 법인세법 제59조의3 제1항 제4호 "양도할 때까지 8년 이상 계속하여 당해 법인이 경작한 토지" [판결문 인용: 92누18849].
이 조문에는 "계속하여"를 통산으로 푼 시행령 문언이 판결문에 인용되어 있지 않아 글자 그대로 옮겼다. -/
def Unbroken (w : World) : Prop := ∃ s, s ∈ w.spells ∧ TillOk w s ∧ 96 ≤ s.months

/-! ## 양도일 현재의 농지, 농지세 과세대상 -/

/-- 환지로 농지에 해당하지 않게 된 토지를 환지처분 공고일부터 1년 안에 양도했다.
구 소득세법 시행령 제14조 제3항 본문 괄호(대통령령 제10120호, 1981. 1. 1. 시행). -/
def ReplotWithinYear (w : World) : Prop :=
  w.basis = .pit5d ∧ VersionOn w 10120 19810101 ∧
    ∃ n t, w.replotDate = some n ∧ w.transferDate = some t ∧ n ≤ t ∧ t ≤ n + 10000

/-- 양도일 현재의 농지.
* 양도일 현재 실제로 경작에 사용되는 토지(지목과 상관없다). [법리 actual_use] 구 소득세법 시행령 제14조 제3항, 시행규칙 제5조 제1항
  [판결문 인용: 88누6252], 조특령 제66조 제5항 본문.
* 매매계약 체결 당시 농지였다. (라)목의 "양도일 현재의 농지"([법리 contract_date_pit] 84누16, 90누4662)와 구 법인세법
  제59조의3의 "양도할 때"([법리 contract_date_cit] 92누18849)는 양도계약 체결 당시를 기준으로 하고, 계약 뒤 매수인이 대지로
  바꾸었어도 같다. 이 법리는 두 조문에만 쓴다.
  조특법에서는 조특령 제66조 제5항 제1호(양도일 전에 매매계약조건에 따라 매수자가 형질변경, 건축착공 등을 한 경우
  매매계약일 현재의 농지 기준)의 요건이 있을 때만 계약일을 기준으로 한다. 조감법은 판결문에 문언이 없어 옮기지 않았다.
* [법리 temporary_fallow] 일시적 휴경 상태에서 양도되었다(97누706, (라)목 사건). (라)목에만 쓴다.
* 환지처분 공고일부터 1년 안의 양도(`ReplotWithinYear`). -/
def FarmlandAt (w : World) : Prop :=
  w.tilledAtTransfer = some true
    ∨ (w.tilledAtContract = some true ∧
        (w.basis = .pit5d ∨ w.basis = .cit59 ∨ (w.basis = .stta69 ∧ w.buyerAltered = true)))
    ∨ (w.basis = .pit5d ∧ w.temporaryFallow)
    ∨ ReplotWithinYear w

/-- 농지세(농업소득세)의 과세대상이 되는 토지(비과세·감면·소액부징수 포함).
구 소득세법 제5조 제6호 (라)목, 구 법인세법 제59조의3 제1항 제4호, 구 조감법 제55조 제1항, 조특법 제69조 제1항
(법률 제6312호부터 "농업소득세").
[법리 farm_taxable] 농작물을 재배하는 토지는 지목과 상관없이 농지세 부과대상이므로 실제로 부과되었는지는 묻지 않는다(92누18849, 90누6064).
이 법리는 농지세(지방세법 제197조)에 관한 것이어서 농업소득세로 바뀐 2001. 1. 1. 이후의 조특법 양도분에는 쓰지 않는다
(그때는 부과·납부 사실 `farmTaxPaid`가 있어야 한다). -/
def FarmTaxable (w : World) : Prop :=
  ((∃ s, s ∈ w.spells) ∧ (w.basis ≠ .stta69 ∨ TransferBefore w 20010101)) ∨ w.farmTaxPaid = true

/-- 조특법 제69조 제1항에서 농업소득세 과세대상 요건이 없어졌다.
법률 제10406호(2011. 1. 1. 시행), 부칙의 일반적 적용례: 시행 후 양도분. -/
def FarmTaxOff (w : World) : Prop := TransferFrom w 20110101

/-! ## 직접 경작의 정의 (조특령 제66조 제12항, 2009년부터 제13항) -/

/-- 직접 경작: 상시 종사하거나 농작업의 2분의 1 이상을 자기 노동력으로 했다.
조특령 제66조 제12항(대통령령 제19329호 신설), 제13항(제21307호부터). -/
def Direct (w : World) : Prop := w.fullTime ∨ w.halfOwnLabor

/-- 직접 경작의 정의 규정이 적용된다. 대통령령 제19329호(2006. 2. 9. 시행), 부칙 제10조: 시행 후 양도분. -/
def DirectOn (w : World) : Prop := VersionOn w 19329 20060209

/-- 직접 경작의 정의 규정이 아직 없다. -/
def DirectOff (w : World) : Prop := VersionOff w 19329 20060209

/-! ## 농지의 대토 (구 소득세법 제5조 제6호 (차)목) -/

/-- 구 소득세법 시행령 제14조 제7항 가운데 대통령령 제12564호(1989. 1. 1. 시행)로 개정되기 전의 문언만 옮겼다
[판결문 인용: 91누1806, 90누639]. 그 뒤 판본(3년 이상 거주·경작 등)은 옮기지 않았다. -/
def SwapVersion (w : World) : Prop := VersionOff w 12564 19890101

/-- 종전 농지의 양도일부터 1년 안에 다른 농지를 취득했거나, 다른 농지의 취득일부터 1년 안에 종전 농지를 양도했다.
구 소득세법 시행령 제14조 제7항 (가). -/
def SwapTiming (w : World) : Prop :=
  ∃ t a, w.transferDate = some t ∧ w.newAcquired = some a ∧
    ((t ≤ a ∧ a ≤ t + 10000) ∨ (a ≤ t ∧ t ≤ a + 10000))

/-- 새로 취득하는 농지의 면적이 양도하는 농지의 면적 이상이거나, 그 가액이 양도하는 농지 가액의 2분의 1 이상이다.
구 소득세법 시행령 제14조 제7항 (나). -/
def SwapSize (w : World) : Prop :=
  (∃ o n, w.oldArea = some o ∧ w.newArea = some n ∧ o ≤ n)
    ∨ (∃ o n, w.oldValue = some o ∧ w.newValue = some n ∧ o ≤ 2 * n)

/-- 경작상의 필요에 의한 대토다(구 소득세법 시행령 제14조 제7항). 필요가 있었는지는 판단(`farmingNeed`)으로 받되,
[법리 swap_resale] 단기 양도차익을 노려 일시 취득하였다가 판 농지의 양도는 경작상의 필요에 의한 대토가 아니다(90누639, 95누3695). -/
def FarmingNeed (w : World) : Prop := w.farmingNeed ∧ w.boughtToResell ≠ some true

/-- [법리] 종전 토지의 양도 당시 양도인이 그 토지를 자경하고 있었다(90누639, 91누1806). -/
def TillingAtTransfer (w : World) : Prop :=
  ∃ s, s ∈ w.spells ∧ TillOk w s ∧ ∃ t, w.transferDate = some t ∧ s.start ≤ t ∧ t ≤ s.stop

/-- 대토 비과세의 요건. 구 소득세법 제5조 제6호 (차)목, 시행령 제14조 제7항(대통령령 제12564호 전).
[법리 swap_tilling] 종전 토지와 새로 취득하는 토지가 농지여야 하고, 종전 토지의 양도 당시 양도인이 자경하고 있어야 하며,
자경할 목적으로 새 토지를 취득해야 한다(90누639, 91누1806). -/
def Swap (w : World) : Prop :=
  SwapVersion w ∧ FarmingNeed w ∧ SwapTiming w ∧ SwapSize w ∧ FarmlandAt w ∧ TillingAtTransfer w
    ∧ w.newTilled = some true ∧ w.intendsToTill

/-! ## 본문 요건 -/

/-- 비과세·감면의 본문 요건. 시행령의 제외 사유(`Excluded`)는 여기에 넣지 않았다.
* `pit5d`: 구 소득세법 제5조 제6호 (라)목, 시행령 제14조 제3항 본문. 8년 이상 자기가 경작(1991년 양도분부터 재촌),
  양도일 현재의 농지, 농지세 과세대상.
* `cit59`: 구 법인세법 제59조의3 제1항 제4호 [판결문 인용: 92누18849]. 8년 이상 계속하여 당해 법인이 경작(`Unbroken`),
  농지세 과세대상. [법리] "양도할 때"는 양도계약을 체결할 당시다(92누18849).
* `rsta55`: 구 조감법 제55조 제1항, 조감령 제54조 제1항 본문·제2항 [판결문 인용: 96누18434, 2003두12929].
* `stta69`: 조특법 제69조 제1항 본문, 조특령 제66조. 2011년 전 양도분은 농지세(농업소득세) 과세대상,
  2006. 2. 9. 이후 양도분은 직접 경작의 정의. 양도일 현재 거주자일 것(대통령령 제24368호), 법인(1999~2001년)은 옮기지 않았다.
* `pit5swap`: `Swap`. -/
def Requisite (w : World) : Prop :=
  match w.basis with
  | .pit5d => Years w ∧ FarmlandAt w ∧ FarmTaxable w
  | .cit59 => Unbroken w ∧ FarmlandAt w ∧ FarmTaxable w
  | .rsta55 => Years w ∧ FarmlandAt w ∧ FarmTaxable w
  | .stta69 => Years w ∧ FarmlandAt w ∧ (FarmTaxOff w ∨ FarmTaxable w) ∧ (DirectOff w ∨ Direct w)
  | .pit5swap => Swap w

/-! ## 제외 사유와 그 단서 -/

/-- 주거지역·상업지역·공업지역에 편입된 날부터 일정 기간이 지난 농지(제외).
[법리] 편입된 날은 도시계획결정(산업입지 및 개발에 관한 법률에 따라 이에 갈음하는 실시계획 승인 포함)과 그 고시가 있은 때이고,
지적고시 승인일이 아니다(96누18434, 2003두4034).
* `pit5d`: 구 소득세법 시행령 제14조 제3항 제1호(대통령령 제12564호). 부칙 제3조 제1항: 1990. 1. 1. 이후 최초 양도분부터.
  편입일부터 1년. 이 사유는 제12564호가 처음 넣었으므로 그 전의 시행령이 적용되는 사건(`DecreeLacks w 12564`)에는 없다. 제13194호(1991. 1. 1. 이후 양도분)부터는 양도일 현재 특별시·직할시·시에 있는 농지만.
* `rsta55`: 조감령 제54조 제1항 제1호 [판결문 인용: 96누18434, 2003두4034]. 특별시·직할시·시에 있는 농지, 편입일부터 1년.
  대통령령 제14869호(1996. 1. 1. 시행)로 3년이 되었고 부칙 제3조 단서: 시행 후 최초로 결정하는 분부터.
  3년이 지났으면 어느 쪽이든 제외된다. 1995년 뒤 판본이 도농복합시의 읍·면이나 광역시의 군을 뺐는지는 문언을 확인하지 못해
  `Locale.city`일 때만 제외로 본다.
* `stta69`: 조특령 제66조 제4항 제1호 본문(1999~2001년 제1항 제1호). 특별시·광역시(군 제외)·시(도농복합시 읍·면 제외)에
  있는 농지, 편입일부터 3년. 괄호의 제외 지역(`cityTownship`, `metroCounty`)은 "없음"을 전제로 삼지 않도록
  `Locale`의 다른 값으로 두었다(판결문이 그렇게 인정했을 때만 그 값을 쓴다). -/
def ZoneExcluded (w : World) : Prop :=
  ∃ z t, w.zonedOn = some z ∧ w.transferDate = some t ∧
    match w.basis with
    | .pit5d => ¬ DecreeLacks w 12564 ∧ 19900101 ≤ t ∧ z + 10000 < t ∧ (t < 19910101 ∨ ∃ c, w.locale = some c ∧ c ≠ .county)
    | .rsta55 =>
        w.locale = some .city ∧
          (z + 30000 < t ∨
            (z + 10000 < t ∧ (DecreeLacks w 14869 ∨ ∃ a, w.firstAssessed = some a ∧ a < 19960101)))
    | .stta69 => w.locale = some .city ∧ z + 30000 < t
    | _ => False

/-- [법리 provisional_date] `d`가 환지예정지의 당초 지정일이다: 환지 관련 처분 가운데 농지 외의 토지로 환지예정지를 지정한
처분의 날이고, 그런 처분이 여럿이면 가장 이른 것이다. 환지계획 변경인가일은 지정일이 아니다(2005두3899 s8). -/
def FirstDesignated (w : World) (d : Date) : Prop :=
  .designated d ∈ w.replotActs ∧ ∀ e, .designated e ∈ w.replotActs → d ≤ e

/-- 환지예정지 지정일이 `d`다: 법원이 그 날을 지정일로 적었거나, 환지 관련 처분들 가운데 당초의 지정일이고
그 날을 쓰지 않을 특별한 사정이 없다(2005두3899의 "특별한 사정이 없는 한"). -/
def DesignationDate (w : World) (d : Date) : Prop :=
  w.provisional = some d ∨ (FirstDesignated w d ∧ ¬ w.designationSpecial)

/-- 환지처분 전에 농지 외의 토지로 환지예정지가 지정된 날(`DesignationDate`)부터 일정 기간이 지난 농지(제외).
* `pit5d`: 구 소득세법 시행령 제14조 제3항 제2호(대통령령 제12564호). 부칙 제3조 제3항: 시행(1989. 1. 1.) 후 최초로
  환지예정지 지정을 받아 양도하는 분부터. 1년. 제12564호 전의 시행령이 적용되는 사건에는 없다.
* `stta69`: 조특령 제66조 제4항 제2호(1999~2001년 제1항 제2호, 2002년 제2항 제2호). 3년.
  환지청산금 부분(대통령령 제22953호 단서)은 옮기지 않았다.
* `rsta55`: 판결문에 문언이 없어 옮기지 않았다. -/
def ProvisionalExcluded (w : World) : Prop :=
  ∃ p t, DesignationDate w p ∧ w.transferDate = some t ∧
    match w.basis with
    | .pit5d => ¬ DecreeLacks w 12564 ∧ 19890101 ≤ p ∧ p + 10000 < t
    | .stta69 => p + 30000 < t
    | _ => False

/-- 개발사업의 시행으로 인하여 주거지역 등에 편입되었다(조특령 제66조 제4항 제1호 가목·나목).
[법리 zoned_before_project] 개발사업지역이 지정·고시되기 전에 이미 주거지역 등에 편입된 농지는 그 개발사업의 시행으로 인하여
편입된 농지가 아니다(2013두9410). 그 밖의 경우는 판단(`zonedByProject`)으로 받는다. -/
def ByProject (w : World) : Prop :=
  w.zonedByProject ∧ ¬ ∃ z p, w.zonedOn = some z ∧ w.projectDesignated = some p ∧ z < p

/-- 편입 제외(`ZoneExcluded`)의 단서. 조특령 제66조 제4항 제1호 단서("다만, 다음 각 목의 어느 하나에 해당하는 경우는 제외한다").
* 가목: 대규모개발사업지역 안에서 대규모개발사업의 시행으로 인하여 편입된 농지로서 사업시행자의 단계적 사업시행 또는
  보상지연으로 편입일부터 3년이 지난 경우(대통령령 제15976호부터 본문 단서로 있었다).
* 나목: 사업시행자가 국가·지방자치단체·공공기관인 개발사업지역 안에서 개발사업의 시행으로 인하여 편입된 농지로서
  부득이한 사유에 해당하는 경우(제20620호, 2008. 2. 22. 시행, 시행 후 양도분).
* 다목: 편입된 후 3년 이내에 대규모개발사업이 시행되고 단계적 사업시행 또는 보상지연으로 3년이 지난 경우
  (대규모개발사업지역 안, 제24368호, 2013. 2. 15. 시행, 시행 후 양도분).
요건이 모두 평가적이어서 판단을 전제로 받는다. 기획재정부령(시행규칙)의 면적 기준·공공기관·부득이한 사유는 확인하지 않았다. -/
def Relieved (w : World) : Prop :=
  w.basis = .stta69 ∧
    ((w.largeProject ∧ ByProject w ∧ w.phasedOrDelayed)
      ∨ (TransferFrom w 20080222 ∧ w.publicDeveloper ∧ ByProject w ∧ w.unavoidable)
      ∨ (TransferFrom w 20130215 ∧ w.largeProject ∧ w.projectWithinThree ∧ w.phasedOrDelayed))

/-- 시행령이 비과세·감면 대상에서 뺀 농지. 편입 제외는 단서(`Relieved`)에 해당하지 않아야 한다.
법원이 이 사유로 비과세·감면을 부정한 쟁점은 `Excluded w`를 증명한다. -/
def Excluded (w : World) : Prop := (ZoneExcluded w ∧ ¬ Relieved w) ∨ ProvisionalExcluded w

/-- 비과세·감면 대상이다: 본문 요건을 갖추고 시행령의 제외 사유에 해당하지 않는다. -/
def Exempt (w : World) : Prop := Requisite w ∧ ¬ Excluded w

/-! ## 규칙에 관한 일반 정리 -/

/-- 같은 개정이 적용되면서 적용되지 않을 수는 없다. -/
theorem not_off_of_on (w : World) (n : Nat) (d : Date) (h : VersionOn w n d) : ¬ VersionOff w n d := by
  unfold VersionOn at h
  unfold VersionOff
  cases hd : w.decreeBefore with
  | some m => rw [hd] at h; exact Nat.not_le_of_lt h
  | none =>
    rw [hd] at h
    intro ⟨t, ht, hlt⟩
    obtain ⟨t', ht', hle⟩ := h
    rw [ht] at ht'
    cases ht'
    exact Nat.lt_irrefl _ (Nat.lt_of_le_of_lt hle hlt)

/-- 부분 목록의 기간 합은 전체보다 크지 않다. -/
theorem total_sublist {l₁ l₂ : List Spell} (h : l₁.Sublist l₂) : total l₁ ≤ total l₂ := by
  induction h with
  | slnil => exact Nat.le_refl _
  | cons a _ ih => exact Nat.le_trans ih (Nat.le_add_left _ _)
  | cons₂ a _ ih => exact Nat.add_le_add_left ih _

/-- 요건에 맞는 경작 사실 하나가 8년(96개월) 이상이면 `Years`다. -/
theorem years_of_mem (w : World) (s : Spell) (hm : s ∈ w.spells) (ok : TillOk w s) (h : 96 ≤ s.months) :
    Years w :=
  ⟨[s], List.singleton_sublist.mpr hm, fun x hx => by rw [List.mem_singleton.mp hx]; exact ok,
    List.pairwise_singleton _ _, by simpa [total] using h⟩

/-- 인정된 경작 기간을 모두 더해도 8년이 안 되면 `Years`가 아니다. -/
theorem not_years_of_total_lt (w : World) (h : total w.spells < 96) : ¬ Years w :=
  fun ⟨_, hs, _, _, hl⟩ => Nat.lt_irrefl _ (Nat.lt_of_le_of_lt (Nat.le_trans hl (total_sublist hs)) h)

/-- 인정된 경작 사실 가운데 요건에 맞는 것이 하나도 없으면 `Years`가 아니다. -/
theorem not_years_of_none (w : World) (h : ∀ s, s ∈ w.spells → ¬ TillOk w s) : ¬ Years w := by
  intro ⟨l, hs, hok, _, hl⟩
  cases l with
  | nil => simp [total] at hl
  | cons a l => exact h a (hs.subset (List.mem_cons_self a l)) (hok a (List.mem_cons_self a l))

/-- 끊기지 않은 8년 경작은 통산 8년 경작이기도 하다. -/
theorem years_of_unbroken (w : World) (h : Unbroken w) : Years w :=
  let ⟨s, hm, ok, hl⟩ := h
  years_of_mem w s hm ok hl

/-- 자경농지 조문(대토가 아닌 것)의 본문 요건은 `Years`를 포함한다. -/
theorem years_of_requisite (w : World) (hb : w.basis ≠ .pit5swap) (h : Requisite w) : Years w := by
  unfold Requisite at h
  cases hw : w.basis <;> rw [hw] at h
  · exact h.1
  · exact absurd hw hb
  · exact years_of_unbroken w h.1
  · exact h.1
  · exact h.1

/-- 본문 요건은 어느 조문에서나 양도일 현재의 농지일 것을 포함한다. -/
theorem farmland_of_requisite (w : World) (h : Requisite w) : FarmlandAt w := by
  unfold Requisite at h
  cases hw : w.basis <;> rw [hw] at h
  · exact h.2.1
  · exact h.2.2.2.2.1
  · exact h.2.1
  · exact h.2.1
  · exact h.2.1

/-- 8년 이상 자경이 인정되지 않으면 본문 요건을 갖추지 못했다. -/
theorem not_requisite_of_not_years (w : World) (hb : w.basis ≠ .pit5swap) (h : ¬ Years w) : ¬ Requisite w :=
  fun r => h (years_of_requisite w hb r)

/-- 양도일 현재 농지가 아니면 본문 요건을 갖추지 못했다. -/
theorem not_requisite_of_not_farmland (w : World) (h : ¬ FarmlandAt w) : ¬ Requisite w :=
  fun r => h (farmland_of_requisite w r)

/-- 직접 경작의 정의가 적용되는 조특법 사건에서 상시 종사도, 2분의 1 이상 자기 노동도 아니면 본문 요건을 갖추지 못했다. -/
theorem not_requisite_of_not_direct (w : World) (hb : w.basis = .stta69) (hon : DirectOn w)
    (h : ¬ Direct w) : ¬ Requisite w := by
  intro r
  unfold Requisite at r
  rw [hb] at r
  exact r.2.2.2.elim (not_off_of_on w 19329 20060209 hon) h

/-- 양도일이 `d` 전이면 `d` 이후가 아니다. -/
theorem not_from_of_before (w : World) (d e : Date) (h : TransferBefore w d) (hde : d ≤ e) : ¬ TransferFrom w e := by
  obtain ⟨t, ht, hlt⟩ := h
  intro ⟨t', ht', hle⟩
  rw [ht] at ht'
  cases ht'
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt (Nat.le_trans hde hle))

/-- 개발사업의 시행으로 인하여 편입된 농지가 아니고 양도일이 2013. 2. 15. 전이면 편입 제외의 단서에 해당하지 않는다
(가목·나목은 "개발사업의 시행으로 인하여 편입된 농지"를 요건으로 하고, 다목은 2013. 2. 15. 이후 양도분부터다). -/
theorem not_relieved_of_not_by_project (w : World) (h : ¬ ByProject w) (hd : TransferBefore w 20130215) :
    ¬ Relieved w := by
  intro ⟨_, hr⟩
  rcases hr with ⟨_, hz, _⟩ | ⟨_, _, hz, _⟩ | ⟨hf, _⟩
  · exact h hz
  · exact h hz
  · exact not_from_of_before w 20130215 20130215 hd (Nat.le_refl _) hf

/-- (라)목 사건에서 양도일이 1990. 1. 1. 전이면 제외 사유가 없다
(편입 제외는 1990. 1. 1. 이후 양도분부터, 환지예정지 제외는 1989. 1. 1. 이후 지정되어 1년이 지난 뒤의 양도분부터). -/
theorem not_excluded_of_before_1990 (w : World) (hb : w.basis = .pit5d) (h : TransferBefore w 19900101) :
    ¬ Excluded w := by
  obtain ⟨t, ht, hlt⟩ := h
  intro he
  rcases he with ⟨⟨z, t', hz, ht', hm⟩, _⟩ | ⟨p, t', hp, ht', hm⟩
  · simp only [hb] at hm
    rw [ht] at ht'
    cases ht'
    exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt hm.2.1)
  · simp only [hb] at hm
    rw [ht] at ht'
    cases ht'
    have h1 : (19890101 : Nat) + 10000 ≤ p + 10000 := Nat.add_le_add_right hm.2.1 10000
    exact Nat.lt_irrefl _ (Nat.lt_of_le_of_lt h1 (Nat.lt_trans hm.2.2 hlt))

/-- (라)목 사건에서 적용되는 시행령이 대통령령 제12564호 전의 것이면 제외 사유가 없다(편입·환지예정지 제외는 제12564호가
구 소득세법 시행령 제14조 제3항에 처음 넣었다). -/
theorem not_excluded_of_decree (w : World) (hb : w.basis = .pit5d) (h : DecreeLacks w 12564) : ¬ Excluded w := by
  intro he
  rcases he with ⟨⟨z, t', hz, ht', hm⟩, _⟩ | ⟨p, t', hp, ht', hm⟩ <;> simp only [hb] at hm <;> exact hm.1 h

/-- 대토((차)목)와 구 법인세법 제59조의3에는 이 파일이 옮긴 제외 사유가 없다. -/
theorem not_excluded_of_basis (w : World) (hb : w.basis = .pit5swap ∨ w.basis = .cit59) : ¬ Excluded w := by
  intro he
  rcases he with ⟨⟨z, t', hz, ht', hm⟩, _⟩ | ⟨p, t', hp, ht', hm⟩ <;>
    rcases hb with hb | hb <;> simp only [hb] at hm

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  basis := .pit5d
  decreeBefore := none
  transferDate := none
  spells := []
  tilledAtTransfer := none
  tilledAtContract := none
  buyerAltered := false
  replotDate := none
  farmTaxPaid := false
  locale := none
  zonedOn := none
  provisional := none
  firstAssessed := none
  newAcquired := none
  oldArea := none
  newArea := none
  oldValue := none
  newValue := none
  newTilled := none
  boughtToResell := none
  projectDesignated := none
  ownAccount := False
  temporaryFallow := False
  fullTime := False
  halfOwnLabor := False
  farmingNeed := False
  designationSpecial := False
  intendsToTill := False
  largeProject := False
  zonedByProject := False
  phasedOrDelayed := False
  publicDeveloper := False
  unavoidable := False
  projectWithinThree := False
  leaseDistance := fun _ => False

/-! ## 환지예정지 지정일(`FirstDesignated`)의 시험 -/

/-- 지정일은 하나뿐이다. -/
theorem firstDesignated_unique (w : World) (d e : Date) (h : FirstDesignated w d) (h' : FirstDesignated w e) : d = e :=
  Nat.le_antisymm (h.2 e h'.1) (h'.2 d h.1)

/-- 변경인가만 있고 지정이 없으면 이 사유가 서지 않는다. -/
example : ¬ Excluded { World.base with
    basis := .stta69, transferDate := some 20100101, replotActs := [.planAmended 19990430] } := by
  rintro (⟨⟨z, t, hz, _⟩, _⟩ | ⟨p, t, h | ⟨⟨h, _⟩, _⟩, _⟩)
  · cases hz
  · cases h
  · simp at h

/-- 당초의 지정일부터 3년이 되는 날까지의 양도에는 서지 않고, 그 다음 날부터 선다(특별한 사정이 없을 때). -/
private def replotted (t : Date) (sp : Prop) : World :=
  { World.base with basis := .stta69, transferDate := some t, designationSpecial := sp,
                    replotActs := [.designated 19980413, .planAmended 19990430] }
example : ¬ Excluded (replotted 20010413 False) := by
  rintro (⟨⟨z, t, hz, _⟩, _⟩ | ⟨p, t, h | ⟨⟨h, _⟩, _⟩, ht, hm⟩)
  · cases hz
  · cases h
  · simp [replotted] at h
    subst h
    cases ht
    exact absurd (show (19980413 : Nat) + 30000 < 20010413 from hm) (by decide)
example : Excluded (replotted 20010414 False) :=
  Or.inr ⟨19980413, 20010414, Or.inr ⟨⟨by simp [replotted], by simp [replotted]⟩, id⟩, rfl, by
    show 19980413 + 30000 < 20010414; decide⟩
/-- 특별한 사정이 있으면 당초의 지정일로는 정해지지 않는다. -/
example : ¬ Excluded (replotted 20010414 True) := by
  rintro (⟨⟨z, t, hz, _⟩, _⟩ | ⟨p, t, h | ⟨_, h⟩, _⟩)
  · cases hz
  · cases h
  · exact h trivial

end VJK.PIT.Farm
