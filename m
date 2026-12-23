Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004857;
	b=xA2ixLLhXMgnFhCxF+Wue3wVedPnLkRj1v6azSy0uv6gmSPbl3RQ9CIjXGOdDVpvQO7N
	 9BGOQEHMaUgYi3Ys8vT4yrP2AGtRZthKywOcJ/+LpOf4d1K4cdW93LbvcPZ17tfsjyH2s
	 Q2ACMUcdBexHskkRDZblCFEG1TW6G47aa+4n40p0J7G5XXOougimQAJsh/OiKtUjJiLw6
	 h0szHok0ze+Byjlkyi1UAOR2NLBTnu1gtN6sKSASjtXyHgg7xSTaQ0arMXoNUSsfflPUe
	 fFrCXohQS5QZLLUo1x85eJjnUWkfbhuygpD/hd0wavbRvBZrX5zuCaUXRtUNvV5TMog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EjkOVQdAFY4WnVx5x/gcFupr9leBTuQCPmMK3EdVtN8=;
	b=s4H4eRCiaqildWxzePeupHl+2Ug57Kr1EkfLZA3mWyV6kDzYu/4j8MO0vlqyY8IpX+Qx
	 X+45NSETXcoKuWukYjqQf+8T3EH/qv6izs/4rAvLb9rXfv0mCjg3u5y06Udenh9+fBwde
	 5uLZdWbBn0hKaJj4moXZBBfsFSA9tjn2DVciQnPxY6+ESWGxYTShhKNpDgs0/mJcFma08
	 Ki6rj8znuQtAp/4ff6STyptE6FqZiQaouqN4CX0f2o/jgNaEtnjUrSZH3MW0xDozolk3H
	 wd8fUiDAxQ/5LbAMkWMFr92Dme6OuFJ1B5MTrbUhZhgLg3cdtEcDw1P5sJiX63TOFRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F1iA0JHL;
	arc=none smtp.remote-ip=74.125.229.139
Received: from mail-dl2-f11.google.com (mail-dl2-f11.google.com [74.125.229.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D69C606A31A
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 05:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D69C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F1iA0JHL
Received: by mail-dl2-f11.google.com with SMTP id a92af1059eb24-1c06e85a231so27608c88.1
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 21:47:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798004855; x=1798609655; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EjkOVQdAFY4WnVx5x/gcFupr9leBTuQCPmMK3EdVtN8=;
        b=F1iA0JHLRb8pONt+t4DsBx/rH9k93rZxllmysAe2Ai4IL/PvF5O2nsog4pxPxdFJKK
         HK1BHdg7WSUClDWP4iIhJLYV+SatUZUI3cNi5vryppJsfhbUx8lhX4IZ5LQM7jZSKWWo
         Ob/y60p5iWPDa5vHWkNkT40EDhSVzIPjiS2RsNdSmQSCMmGJQ2XbRuT6zTcv4PPKnLKN
         0aQ/2GAUY2AncRDGLJNr+tjH0eHUrYBl9ngyB1r+LJuCR8uXP4f7XIKNJOWH94yRto7e
         LC1yR000UFkDMZE9vntlnJR6zgttny2COzuikxp2Ny09cylcwUWxenM4ADTAOh+xQSSb
         BInw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004855; x=1798609655;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EjkOVQdAFY4WnVx5x/gcFupr9leBTuQCPmMK3EdVtN8=;
        b=DgBOXRKXFzLaHoibnV6JmdRurnuImxYc6B9vfATLqmwXN1HgTgpeS1WQLTg+s/K2CN
         cIltehVZSCkVy7DOH9d2CedLn1IKP8It/GTZpafqL2LJyo6GWdUmLrKEvyAxK18sQGYs
         AX/QCnJZpyJ4ILnWPXp6ZNMv4Mie9hO9Gua38WMz1Uoy91Aprb0lOtEEo5CSUis70i1j
         cSOo6/SZgF4p5yU3GbVcohxh5SIhWvWVoVp/+86SzwNYTIiOkRfzt5QX9CYq1JIrT185
         mYItYOyuuA0YzABySgP68rUCUH4PEXZCxwTL/1F0qog4wGTtxGnUBMw3/95o6flFiCRX
         pFdg==
X-Forwarded-Encrypted: i=1; AL+hErFmuVFmJ89ybMHYs4S1tGezibaeX2jgO2nvTcq8BFjYext7Q/3iiSeUabmdGlntFS5vuIFRaIoCvMh01+avYpE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIzBbo6C1axh26U5VY9o0qpG4EGOgNb4Iu8xvm0kMtMfdqMboa
	GkrMO1xpAapUjRhgSP7dJnuDdJvEQFMR+7Lj2jpRWuSqXha9tdhnncpb
X-Gm-Gg: AZFdTZexeEE1oK3ldbFSGQ9jpQS7dR5IPnzkOUb2cBtvcPxLPHn85ZRWcaYkv+nKeKw
	iIzvW/Q69WFAfs74aCiOPwvJWjliPpTWXt+NbgCBctpZNtN62szxZGGb4WfUZJ6jHNJjkRKEsMN
	aP0NPS9nxurscp73MeyCUIdLC//bX8IIaFNElpBjRvrU4uw6kAjojAqxOJXhQ8BbW0dSC9eq+vj
	d4y4UIRrZnqXJP1GFEPtAs4GTXbJL0flPAYl40pVRBGZEU45rRU/dsGa+nQwJdpxLXEaj4FgS8m
	+H2JASZOPzw8+atbFW2XGK9CTVUd2aTXdgUc+GpTEeBxzVSa1YtmoUGOxiC+4V6pAasL5ZiBn6q
	Ai5kDSq2ILj25zSuWFbZ5LTqq7ZKyTm4cY9tFJGKQB5PvSMzGni3hlCJnW/TNv1/xg8UGyzJHGz
	L64viI2tMUCSPJvCpuMcArVzy5DMfObLnT6qx0NPYLd5puw7TwttDOspEZpgyHOsLysjd5o1qmx
	W1ECMFAMLHre8DPkyrauygBrXfJVHFOPIKhG/+QNFjV2ETSr8SrYncAdw6VbMpt3MMjjt7yuS9+
	MQ1rf0YYYRSOfDaH0NdY53jLDQiezNrCMS1/FxogFFvgTzYgXYY=
X-Received: by 2002:a05:701b:4582:20b0:1b5:aa3f:5eda with SMTP id a92af1059eb24-1c9bbc5bb1emr4017465c88.13.1798004855407;
        Tue, 22 Dec 2026 21:47:35 -0800 (PST)
Received: from [127.0.1.1] ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm38065383c88.14.2026.12.22.21.47.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:47:35 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	=?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
	Pu Lehui <pulehui@huawei.com>,
	Tiezhu Yang <yangtiezhu@loongson.cn>,
	Huacai Chen <chenhuacai@kernel.org>
Cc: Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Puranjay Mohan <puranjay@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Hengqi Chen <hengqi.chen@gmail.com>,
	WANG Xuerui <kernel@xen0n.name>,
	Shuah Khan <shuah@kernel.org>,
	bpf@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	loongarch@lists.linux.dev,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf v2 0/3] bpf: Fix bpf_strrchr() char handling and RV64/LoongArch64 narrow unsigned kfunc args
Date: Wed, 23 Dec 2026 13:47:12 +0800
Message-ID: <20261223054712.3047320-1-li.richking@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v1 of "bpf: Take a char in bpf_strrchr()" changed bpf_strrchr()'s second
parameter from int to char to match bpf_strchr(), bpf_strnchr() and
bpf_strchrnul(), and added a selftest with a byte >= 0x80 ('\xe9').

As Sashiko pointed out on v1, changing c to char fixes x86_64 and arm64,
but the new high-bit selftest (as well as existing bpf_strchr(),
bpf_strnchr() and bpf_strchrnul() calls with bytes >= 0x80) still fails
on RV64 and LoongArch64:

- The kernel builds with -funsigned-char, so BTF encodes char as an
  unsigned 1-byte scalar (BTF_FMODEL_SIGNED_ARG unset).
- Both the RISC-V LP64 and LoongArch LP64D ABIs require callers to
  zero-extend unsigned 8-bit and 16-bit arguments to 64 bits, so C
  callees compare the register without masking upper bits.
- Both BPF JITs skipped unsigned 1-byte and 2-byte kfunc arguments,
  leaving sign-extended upper bits in the argument register when a BPF
  program passes a signed char >= 0x80.

Fix the RV64 and LoongArch64 BPF JITs first (patches 1 and 2) so narrow
unsigned kfunc arguments are properly zero-extended, then switch
bpf_strrchr() to char and enable the high-bit selftest (patch 3).

Verified under QEMU across x86_64, arm64, riscv64 (both Zbb and non-Zbb)
and loongarch64. AI tooling assisted with the cross-architecture JIT
audit, patch preparation and QEMU test automation.

Changes in v2:
- Prepend patch 1/3 (RV64 BPF JIT narrow unsigned kfunc zero-extension)
  and patch 2/3 (LoongArch64 BPF JIT narrow unsigned kfunc
  zero-extension) as reported by Sashiko on v1.
- Shorten test_strrchr_hi() within 80 columns in patch 3/3.

Link to v1: https://lore.kernel.org/r/20261221065554.10647-1-li.richking@gmail.com

Li Ruijian (3):
  riscv, bpf: Zero-extend narrow unsigned kfunc arguments on RV64
  LoongArch: BPF: Zero-extend narrow unsigned kfunc arguments
  bpf: Take a char in bpf_strrchr()

 arch/loongarch/net/bpf_jit.h                              | 14 +++++---
 arch/riscv/net/bpf_jit_comp64.c                           | 45 ++++++++++++---------
 kernel/bpf/helpers.c                                      |  2 +-
 tools/testing/selftests/bpf/progs/string_kfuncs_success.c |  2 ++
 4 files changed, 38 insertions(+), 25 deletions(-)


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.43.0
