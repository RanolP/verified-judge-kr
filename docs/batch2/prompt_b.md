# B 단계: 검증용·hold-out 추출 (규칙을 모르는 상태로)

인자: 영역 `<D>`, 묶음 번호 `<N>`.

1. 추출 지침 `/home/user/verified-judge-kr/docs/<D>/extract_prompt.md`를 처음부터 끝까지 읽고 그대로 따른다.
2. 묶음 파일 `/tmp/claude-0/s/354719452593/scratchpad/b/<D>_<N>.json`의 `files`에 있는 판결을 모두 읽는다. 판결 파일은 `/tmp/claude-0/s/354719452593/scratchpad/pk/세무/대법원/<파일명>`. 전문까지 읽는다.
3. 결과는 JSON 배열(판결 하나에 객체 하나, `file` 키에 파일명 그대로)로 묶음 파일의 `out` 경로에 쓴다(UTF-8, ensure_ascii=False, indent=1). 다 쓴 뒤 파싱되는지, 판결 수가 `files` 수와 같은지 확인한다.

엄격한 규칙:
- 읽어도 되는 것은 이 문서, 위 지침 파일, 묶음 파일, 그 판결 파일뿐이다. 저장소의 Lean 파일(`VerifiedJudgeKr/`), README, `scripts/`, 다른 추출 JSON·TSV는 열지 않는다.
- 판결문에 적힌 것만 옮기고, 없으면 null. 추측으로 채우지 않는다. 쟁점이 지침의 대상이 아니면 kind 'other'.
- holding은 대법원의 판단 방향 그대로 적는다. 웹 검색 금지. git 명령 금지.

끝나면 한 줄로 보고: 판결 수, 대상 쟁점(kind가 other가 아닌 것) 수, 읽지 못한 파일.

임시 파일은 `/tmp/claude-0/s/354719452593/scratchpad/t_<D>_<N>_b/` 전용 폴더에만 만든다. 공용 폴더의 `show.py`, `w/`, `c2/` 같은 이름은 다른 작업과 겹친다.
