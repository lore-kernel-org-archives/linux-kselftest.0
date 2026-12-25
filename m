Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798227974;
	b=rS2WLNB59cXUJrjyG4n4Jve6Dc88KG0evemzjm5N21W0oNIXeGG7sVqXA4adDmwDad6N
	 Z92inK0HWnvjkLZQcfVtFqKn3FFgi9acoH7d+665EDsCJecwYZA+9MDssb6bvwV701CLo
	 QECVYp3MOA2iSe9y5oOBpzZSCUCJH4sNK1hz7+FBJggxSC3kB1nyyT9BwdpkiJ6mhVeDd
	 mxkY9PJWvVJwsxmZr9uPhJqNfte1ILxBbusFl7OF6gqVEpuVlk1lmzFqmOGeIyQTvgCAP
	 rQRi4fGUnbw4611zy8ZlKM6n+B6+obgOXSK/6oJBP614gQ2btjwmAK/GfQK5xzzjJFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798227974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U6xj+rkmbt+6KJK0DYaqWrT3pjZMF9rFqoKIqEu4oR8=;
	b=Ns8S9E1pT+xqWNzcCZIX+vet6k49cpPjAHbMuyKYKtYScxBiUeQtSK2i40NdiYdnYpHe
	 mlAYip6KR/iV4Rh+xWuD23SHi1dVO6C5j3hFXexjbmD1HW4Yjiw+ZeTmZd4nLdSkthp5l
	 YvZNtuayQbxeJTjeIclCp+JjooURtd7CWHKHczkDUHY7DN/DdRAMcUEwpdwuXJEIlDwjk
	 51JBEa2/h79AolewZ4w7f1xfeC2BgU/K2x4BmQsdXtWLt5OMNAxtk1RUCwVjqvZ1Ux80U
	 vE3kALKAfYA16gS0ukKNaA6fa5LeN/DDFXKLLvGoM8CfCl/aVjtgT7srunNcH98ULfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jq9ewYeu;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00426606A31A
	for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 19:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00426606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jq9ewYeu
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bbf590f4fdso1050721a91.1
        for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 11:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798227972; x=1798832772; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U6xj+rkmbt+6KJK0DYaqWrT3pjZMF9rFqoKIqEu4oR8=;
        b=jq9ewYeuhXP+sadw1+aftFc4P1rVmK8Oqwni5//GsCuUV49Y1fAoHlX41vEegiydzN
         oC+PUqpjzlsrps3tYJPnjlGPjk7smJifpZqBOIHt1GoHtzq7RA29YsG51duoBKg+3Hjk
         lWWZO/Ukwol19EBR3M193HCpaoOilKK49f82Z/klyC6meJC273id8xysMmQclGvHqfSY
         N2r8I9kS+TSK0k9xuWwxt/xnAWtEM9wfHnuQ5Ev3yVGOoT5Dlbk++fTwGu8bBbuni+Hy
         /LuS5pVydEkAoDOC/5KSVf6E/jJUVIlcTOtFne+mAVygBJ7GwWjG+Td08D1PENm0IT04
         Clyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798227972; x=1798832772;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U6xj+rkmbt+6KJK0DYaqWrT3pjZMF9rFqoKIqEu4oR8=;
        b=wUcJxzt+S3dUWEd4MG6dUqfePhY0vGcPHFtsT0QJ8I0iiDqweT7JIfTdMJWbugkxwu
         2FU7XhDlR+cU/vQoUHW4d/Uvhe3/LGgvlrlXkfnOV973KVzrjFrxpDnmhiIeVceo2R8L
         Cr9wKxUvNPTxRaIv4rlxDEgkC5QFGyzm+cKo4Gdkm7z+7WRVu06w5+fI+79a7/w6DV4U
         ga8ASIqdo2uZYK8Z/W93jMqhqq7Y1VfkSh8gppKupBVhrp5vOad0hNbAKLgtoX+Pnkon
         QEcZd0FbtpYYThYVD7TmnEClePCbFQkTVZBB6HQOBnrloPn6gH4IXMtaQU6+HsB2HRNr
         XKCQ==
X-Forwarded-Encrypted: i=1; AL+hErHzfAebP+G/vYC/PMf6L8AAzT+LG/ffkvMwPu1PJpSQnqlZcm5tRdDgb3PlFBSCiXs3iUqXNcQO7aQnyKzkbsA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/TxO7Eqb7Mupzr4vyrzzX89hZ3FiqDFg7wnOYMVBSlHImH+gy
	vhdjeRSGCejc9JDvadZnwQdBIavpgHcLnmSJKwCIa0Zqr0qNxmpxWtak
X-Gm-Gg: AZFdTZcD3bmXP40osYUauTOgILSB9kXCneCU0EziDWA+0Rpg8PZew9h1Szh9bD4a6rt
	oBxK8dW/+XeSTS5WQTFrWjev9iPooy0GRIZlBTZF+R6qUN84Ssuc1qdylD18Pa2RkOI0LGGCSiq
	fnT5DA78nNx87CKioz7OvfV/KuLgbTQYBa9UXBlBIciMQdKB4KArQ8AERp+47R6j4f86EwRIet/
	ZYZRqk+WPkle1vBeCSc79jnaMdsXFjciKCbccLGqItaDEjoSGdxFvOqmWqlwpWI6zIwDCReuOcu
	Tvpscm5Usz6w9GI8NYP0WC88j3aoy6T3IENEwv27ks6uRl++4lzmSS4w2DT1Z9gAmAMDGBy27M1
	bhYayb3byWWjUZjBCXtnkQVvNT9+gE5kk/GOf9/5D3ABH7DxtwKmZXboBF4vgXHi8z36xPPMZ7H
	ZQRp48gF1ZO22z9r5DpKGU+Heu3ucMcmui6hXKfg5B+KdPy3yyUR8L1OO8KS406k19hnEXv9h9F
	Arw7+rRTvfkpqoTFlpH7dM7NOQiDcJ98Bmfr/4a38jgqcyaZStqFwV8H6ciSX/pmKZ2l0uF8ygH
	ZLestgvxrm+TsQkl0PY2ihPCyi6qu2bmzz2lUaaDec+dXUdfRTcZNrlladI67jCNKLt0R8wMJK1
	g+VTu75pCtgBNNHyYu3IDWAbY1yXjDHbRmLmXv1UNauoi+cXlKEzKEV2ajg==
X-Received: by 2002:a17:90b:5866:b0:3bb:7551:85d7 with SMTP id 98e67ed59e1d1-3bbbaed2b80mr9283857a91.9.1798227972211;
        Fri, 25 Dec 2026 11:46:12 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb79f00fd9sm29101618a91.14.2026.12.25.11.46.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:46:11 -0800 (PST)
From: Swarn Priya <priya13swarn@gmail.com>
To: bpf@vger.kernel.org
Cc: andrii@kernel.org,
	eddyz87@gmail.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	martin.lau@linux.dev,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	ihor.solodrai@linux.dev,
	emil@etsalapatis.com,
	a.s.protopopov@gmail.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [PATCH bpf-next 0/2] libbpf: Adjust jump table entries when linking objects
Date: Fri, 25 Dec 2026 11:44:30 -0800
Message-ID: <20261225194432.406225-1-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

With clang 22 and later and -mcpu=v4, a large switch becomes a jump
table in .jumptables and an indirect jump. Each entry is the offset of a
target from the start of its code section, written without a
relocation. When bpftool gen object links several objects, the code of
every object after the first one moves, but its jump table entries do
not, and libbpf refuses to load the linked object:

  libbpf: map '.jumptables': invalid jump table value 0x48 at offset 128

A real program that hits this is the modern probe of falco-libs: 176
files linked into one object. Built with clang 23 and -mcpu=v4, none of
its 206 programs load; with this series all 206 load. Its default build
does not pass -mcpu, so only v4 builds are affected today.

Patch 1 adds the offset of the code section in the output to each entry
of its jump tables, once per table. Patch 2 adds a selftest that links
two files, each with a switch in a program and in a subprogram in .text,
and runs every case. It runs in test_progs-cpuv4 and is skipped when the
compiler cannot emit indirect jumps.

LLVM could instead emit relocations for these entries, but objects built
with clang 22 and 23 have none, so the linker needs this fix either way.

Testing, on x86_64, bpf-next 6eb627effe3d, selftests built with clang
23.1.6, with and without the series:
- test_progs, test_progs-cpuv4 and test_progs-no_alu32: no new failures.
  The only differences are stacktrace_build_id and tunnel/ip6tnl_tunnel,
  which are flaky: run alone with the series, the first failed 1 of 3
  times and the second passed 3 of 3 times. Tests that need bpf_testmod
  fail in both runs; it does not load on this machine.
- The new test fails without patch 1 with "invalid jump table value",
  and passes with it.
- The output of bpftool gen object is byte-identical with and without
  the series for every selftest object linked alone (3559) and for the
  multi-file skeletons, except the new test's.
- falco-libs (github.com/falcosecurity/libs at 0815626f9fe8 and 0.26.1),
  clang 23 -mcpu=v4: 0 of 206 programs load without the series, 206 of
  206 with it.
- The series applies unchanged to bpf-next 204d9a62039b.

Not run on big endian.

I directed this work and reviewed the result. Claude (Anthropic)
assisted with tracing the cause, writing the code and the test, and
running the tests.

Swarn Priya

Swarn Priya (2):
  libbpf: Adjust jump table entries when linking objects
  selftests/bpf: Test jump tables in linked objects

 tools/lib/bpf/linker.c                        | 131 ++++++++++++++-
 tools/testing/selftests/bpf/Makefile.skel     |   4 +-
 .../selftests/bpf/prog_tests/linked_gotox.c   |  64 ++++++++
 .../selftests/bpf/progs/linked_gotox1.c       | 153 ++++++++++++++++++
 .../selftests/bpf/progs/linked_gotox2.c       | 138 ++++++++++++++++
 5 files changed, 481 insertions(+), 9 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/linked_gotox.c
 create mode 100644 tools/testing/selftests/bpf/progs/linked_gotox1.c
 create mode 100644 tools/testing/selftests/bpf/progs/linked_gotox2.c


base-commit: 6eb627effe3d01088c29ad34b9d9434141efd8a3
-- 
2.53.0

