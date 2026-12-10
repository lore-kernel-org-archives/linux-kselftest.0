Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880030;
	b=hpm6nscYQg5R4FrmT35yx/r4vgrnGHfucmHgY8PompCOtqaA0i56596tcUSKqTAbjfTn
	 48wCKGVTqxm+Q7K3G70zx7RKXnowy1NANvpHGN9mTlq+8PyzprrjCRW7n3dDBlk9I77Pc
	 j0Evke8WQxp1EMC3y2fr+gmmscXnFYp+3ia5yqjkVlcx9PgL9KKDNMyI98uoNAJ452Rmx
	 BDnpimujycyUWVcvFxNnZeYCYdWvWSu3YQ8Pb0q9J0pnT0w7JbJZ4dzc9RV1lKuAFh0PN
	 qNJ5yOJLY+KDXGeawvf0lpmopwH9vmFvcJL4Bw3i9WGtwlgHjiUNyQjZ99R7qtBV5sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xzJFFZr0bINzmM7MpdDfT1clP3Rhkf7ObAy8zLWH6v4=;
	b=rzZujx2kkjKN9IHn6mvKoCCAOn45T09LpaBge73EMfiqQyBcAHAGWQXuGqeNu7VZlKVr
	 /eNWVDYbV0I6XQ8omrafc4myHdszOSIwMwOCxPsqEqDigaJqTXY40bm5j4pvA2gh8swLR
	 Iam+85qvZ6qFPKnj8SUYuA0BrhQf8rwdJVKJs9SrpshfyzKrG78UCZJDal6MBVo8nURiw
	 5fTST3NAzEI/tiKxhJcf+sGVvkGpYEZl79+A7nTLSm/0WQMarsAwoJQPJETXfAIWrjL2V
	 3kV6jtCCLpAvBu4P1EIv9oKhI9T5JOLe6A6egnoqmxT9HUr7Bzk0A7xjfdBSSzFkIQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NnuYzOiz;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B33E0606A31D
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 05:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B33E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NnuYzOiz
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso108268f8f.1
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 21:20:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796880028; x=1797484828; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xzJFFZr0bINzmM7MpdDfT1clP3Rhkf7ObAy8zLWH6v4=;
        b=NnuYzOizrQFURhMAxzSB37HhledyFSjWLZuOEqbaD/7jMUtbDhPOO2eFdKJBfwMW0N
         gfYgoer17cV60LVmPJ+2iguHEPcTcpymszbzKgVE/rfwTeEiJxYRwKyGKaHOB7z8ITkD
         1B9QxAcv6cVXZuExe++a0ZoK88tMktZwP26cwxlb/RBkg1sfsxQjp5bct3VAfk0EAzrR
         BvRqajPxbIWmeBflO7KMaB0CjvyP5P+tC6h0UUn4OMoT8uj9BPV9HRwSu7QCtOxkI37y
         HlZ4IZBqsNpSBigVjlO4Os+1ssXkBV4vxmkcnWz4gHWa6FqXiRR624sDUDFqBX4qDhwL
         RNSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880028; x=1797484828;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xzJFFZr0bINzmM7MpdDfT1clP3Rhkf7ObAy8zLWH6v4=;
        b=ZffbLXr4YxgEZFnlUBaQckIfjO9eFJZZxlR84Y1X4JBSA1v87Be4mvCgzXyi2nrq38
         cWM6yGTdLsRYAI25IorPJrCqNXEq0QPZkjOQ3+uLUkNpVcNpdnDeF1AnvFpWgTJt+7jh
         zz/cRN2qwTz2D+/X+DA6RS1rIhxNty/TezvF/t6AcRGMI3Jgczr/eHJ1riTI7uPOMQpV
         TZ1hFtxwunOYllMU72+owMVIOnI5SLze+yIMkjfXexB4FLN2C1cspkSnWOVCbuiHJ1L3
         wEpyRZMJC+wDca3IC9G3SuUq5BWl77xxaeNzhw5lwWh/DOmRfXCbjpcciibyRsnKGoUo
         XaCA==
X-Forwarded-Encrypted: i=1; AL+hErFDamcx5jJahgNRT0ycpiW1XFlDJMvJO7AsEqeHEt0OCOVY5uY8+ZVg851OpBPndrsxoJ0jgODZob/G8y5uJrk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHX3uUGd2DSC8fAr+v7MlydLC83ef/viSpSNPuzjjQReDiJmPQE
	VDNWwFv4WN/LGtyQvzqOdppMn84PBtmJn6+G5IgAjvvmlfGDtPW60yk2
X-Gm-Gg: AZFdTZdIEwEkWZS++rYpSxtX7QWKpkhe6juuF18Ea7ypvi/cMeFZBh7tjbKTyJErdUv
	OaFiS+c4D0euvYUuGxlnWdr6qFRvAH3zldTucSV6tu+K/iXvfjQ9t4QiVWNQ9mHvoRd3KROAYv1
	1JYNruzeGJKJLrCSjzUgJEVxd6xcpd9PRi8Vwd3/39Xs2VNyG/cpBaGicoXd5O9KIWsO4JN4m60
	1XeVD1/Jp4NFetRfuRfQzJREFGCjxyZD0pBeWV4B1aA8CapOAA3xF2GmTMjVy5ajv2J8Izi/+JS
	/5cgGH2sjEtERKjnV/FDbwbdxTAigKBSYuBFFBkvQe94LEXUQV+ENzDoNiw1x0EjNSATa/ay+/r
	6vEXIHDFMQE21QZlouDtJ8CFV/HmozYHN7mht8PonF2yLCq3dS22loUihYBpLDCaX4r2j2uPoGN
	b+ig1wx4jx+FHA3uImx2y5SIROsBXmOh70LbPfNv7c78UE/mfJVIYuZ1ed3Py5levhUy6uY5QvL
	fHyc9pbozz576HsviQnVvCvWeVb3sWIy454KtVBY2eAyHoW0vqhNNFmLvRONU4a/sSOE88Bxe9K
	E6uOf8kLMpV7X23h13IhNosTZZR9WkMvmuUmRy9nwmVHgftV3yjn5MGgVW7XHRgG92yl
X-Received: by 2002:a5d:6e12:0:b0:4a7:45a2:ec26 with SMTP id ffacd0b85a97d-4e045d5d726mr7099171f8f.16.1796880028010;
        Wed, 09 Dec 2026 21:20:28 -0800 (PST)
Received: from 164-37-236-41.. ([164.37.236.41])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a338d12sm10562283f8f.56.2026.12.09.21.20.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:20:26 -0800 (PST)
From: =?UTF-8?q?Mehmet=20R=C4=B1fat=20=C3=96zkal?= <mehmetozkal12@gmail.com>
To: bpf@vger.kernel.org
Cc: andrii@kernel.org,
	eddyz87@gmail.com,
	ihor.solodrai@linux.dev,
	ast@kernel.org,
	daniel@iogearbox.net,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next 0/4] libbpf: Harden BTF parsing and btf_dump against invalid BTF
Date: Thu, 10 Dec 2026 08:20:11 +0300
Message-ID: <20261210052021.119122-1-mehmetozkal12@gmail.com>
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

Running "bpftool btf dump file X format c" on crafted BTF files found
three ways in which BTF that btf__parse() accepts crashes libbpf or
bpftool:

1. A FUNC_PROTO return type ID past the end of the BTF is not
   validated; btf_dump then reads out of bounds.
2. A member whose type has no alignment (an INT of size 0) after a gap
   makes btf_dump_emit_bit_padding() divide by zero.
3. A reference chain that comes back to itself, e.g. a PTR to itself,
   makes btf_dump and bpftool recurse until the stack overflows.

Patches 1 and 3 reject such BTF in btf_sanity_check(), patch 2 makes
btf_dump survive a zero alignment, and patch 4 adds a test for all
three. Patch 4 only needs libbpf, no BPF program or kernel support.

Only crafted BTF triggers these; BTF produced by pahole or the kernel
does not. All BTF on the test machine still loads and dumps with the
series: the vmlinux BTF and all 97 module BTFs.

Testing: each crash reproduced with an ASan/UBSan build of bpftool on
the base below and is gone with the series. The new test was built
against that libbpf with gcc and clang -Wall -Werror and run outside
test_progs with a small driver: without patches 1-3 the first two
subtests fail and the third dies with SIGFPE; with them, all pass.

The series was written with the help of Claude Code, an AI coding
assistant. I reviewed the code and the tests.

Mehmet Rıfat Özkal (4):
  libbpf: Validate the return type of FUNC_PROTO
  libbpf: Don't divide by a zero alignment in btf_dump
  libbpf: Reject BTF with reference loops
  selftests/bpf: Test libbpf on invalid BTF

 tools/lib/bpf/btf.c                           |  73 +++++++++-
 tools/lib/bpf/btf_dump.c                      |   4 +
 .../selftests/bpf/prog_tests/btf_invalid.c    | 136 ++++++++++++++++++
 3 files changed, 212 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/btf_invalid.c


base-commit: b44c1fbc3808f72bebf59bad1cc1a00594b7d715
-- 
2.43.0

