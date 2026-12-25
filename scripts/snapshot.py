"""git의 index나 커밋을 파일로 꺼내지 않고 pathlib처럼 읽는다. 쓴 것은 메모리(written)에 남는다.

집계 스크립트들이 쓰는 pathlib 기능만 있다.
"""
import fnmatch, io, posixpath, subprocess


class Snapshot:
    def __init__(self, rev=None, cwd=None):
        """rev가 None이면 index."""
        args = ['ls-files', '-s', '-z'] if rev is None else ['ls-tree', '-r', '-z', rev]
        out = subprocess.run(['git', *args], cwd=cwd, capture_output=True, check=True).stdout
        self.files = {}  # 경로 → blob
        for entry in out.decode().split('\0')[:-1]:
            meta, path = entry.split('\t', 1)
            self.files[path] = meta.split()[1 if rev is None else 2]
        self.written, self.dirs, self._cwd, self._cat = {}, None, cwd, None

    def read(self, path):
        if path in self.written:
            return self.written[path]
        if self._cat is None:
            self._cat = subprocess.Popen(['git', 'cat-file', '--batch'], cwd=self._cwd,
                                         stdin=subprocess.PIPE, stdout=subprocess.PIPE)
        if path not in self.files:
            raise FileNotFoundError(path)
        self._cat.stdin.write(self.files[path].encode() + b'\n')
        self._cat.stdin.flush()
        size = int(self._cat.stdout.readline().split()[2])
        return self._cat.stdout.read(size + 1)[:-1]

    def children(self, directory):
        if self.dirs is None:
            self.dirs = {}
            for path in self.files:
                while path:
                    parent = posixpath.dirname(path)
                    self.dirs.setdefault(parent, set()).add(posixpath.basename(path))
                    path = parent
        return self.dirs.get(directory, set())

    def root(self):
        return SnapshotPath(self, '')


class SnapshotPath:
    def __init__(self, snapshot, path):
        self.snapshot, self.path = snapshot, path

    def __truediv__(self, other):
        return SnapshotPath(self.snapshot, posixpath.join(self.path, str(other)))

    def __str__(self):
        return self.path

    def __lt__(self, other):
        return self.path.split('/') < other.path.split('/')

    @property
    def stem(self):
        return posixpath.splitext(posixpath.basename(self.path))[0]

    @property
    def parent(self):
        return SnapshotPath(self.snapshot, posixpath.dirname(self.path))

    def relative_to(self, other):
        return posixpath.relpath(self.path, other.path or '.')

    def exists(self):
        s = self.snapshot
        return self.path in s.files or self.path in s.written or bool(s.children(self.path))

    def glob(self, pattern):
        """한 디렉터리 안의 이름 패턴만."""
        return [self / name for name in self.snapshot.children(self.path) if fnmatch.fnmatchcase(name, pattern)]

    def read_text(self, encoding='utf-8'):
        # Path.read_text와 같게 줄바꿈을 \n으로 읽는다.
        return io.TextIOWrapper(io.BytesIO(self.snapshot.read(self.path)), encoding=encoding).read()

    def write_text(self, text, encoding='utf-8'):
        self.snapshot.written[self.path] = text.encode(encoding)

    def mkdir(self, parents=False, exist_ok=False):
        pass
