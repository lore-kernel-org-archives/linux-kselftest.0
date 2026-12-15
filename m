Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797311083;
	b=EhAKMI08JxSypcR5K/qVSd/OV04og6DDuDigFwzoeSrZ2eD76iCvtY7q4gMueKt+KB8K
	 82ExbaO+ZY4jhoE7mF/uU+I2PbDJN+LJo58//TUqeM4Amhb7mLsh/klwxdBo6ZKNbEKND
	 ljNGRUfCtXrzf5YFxke5zrL1gG/pKRIF9y5JKwYoZQ5eKJHwlwv1Y4HNQYxpwNllA+QdG
	 Jpqv5sxDM/fFd7KSNKHtrmNV8YeTUZk6qdnP+Ce2WHN1i8dUVIyi+4u4Nynngzn2msEuV
	 3AsWPEhhsRW7dcu/6F7TemyInRQGoclaa0V0VVRnd5wymXmUaCuLfV8PCmsncgGtxlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5P4LnT0ObYxC0qzVxL5XiBaeycSWKXVgAXOnJwjGZbI=;
	b=Cp5diX4LJXTca/uBs/cWKegJOu7h5he2HHsXCwGrzOHNcxxLZ7/8eDNrfkbJjD3v1Kbq
	 ZkESpMBW9J66aYRih2RHEQuZXgWUg7melUO48rRj2SJ1vOtkSITZztYBvBSm88ecGkeIz
	 CQmTszPlfpWUS7d7XwFdMCb1gq+wBaHe8MO+HOTK7dFsPy+yEnQDWcjabhZQnAlbV0AIk
	 LiQpzqXkMxEBeV3tbT5s5UsFIf3W8mIfdwE/7P7SOrEFS08lNZZWjInfOyzbPN50zeWCs
	 10+E59t52zEa/OlELab99lUz1aPafEEVEl+SfqgqPEaRVTQ6eu/dsE21bAUXyDTIsug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c1rKQAQV;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 857E7606A31D
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 05:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 857E7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c1rKQAQV
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f046b0adc0so2372305ad.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 21:04:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797311082; x=1797915882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5P4LnT0ObYxC0qzVxL5XiBaeycSWKXVgAXOnJwjGZbI=;
        b=c1rKQAQV1ZF7ZN1qDkKmwwngfhXRmz2peuA+2uGPKJ7jP+XG4Hx422yWzH3Ee2L8fb
         a4hPB7uUMWeTu3RtQvXKtP0Tl71ovI2WVtXwowBvr9hCnTIXxvjWr2EOeVl450h7nCTr
         5ewKREPQ+bFSWA2IMCbGOMf9uYNBqNNmlktazL2F4O2S9nUbXvI6Pj84EsWwyDvMggWu
         9+MKFghE3WC4YGg/6s4BpyrpYNE6zdg6PEvrOeb9QEV2ES1haXoQhMyinrRn7itDXJhe
         ESiyDqIVg7GVwH7h00jzHGghH17LX6xoeVTLeQTt+0Znla1/8iv/iIRFqnwHt3FexGsf
         7yBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797311082; x=1797915882;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5P4LnT0ObYxC0qzVxL5XiBaeycSWKXVgAXOnJwjGZbI=;
        b=qoTpz/kEnpuewKYuJO+M0k/BvGHH1MXHhhF3w7uNZTfrd6mgvvfudjLoMUHxOE4O5l
         FXzLkyyq1bRa2kqFYknFSmOx77tDlaxgsBJSHL10/M6zbe/rUOrUENLp6uKtC3SphSEL
         m5Fx/TV2SW6b8BA1PPigvZnBqeXKcwGZDq3pj2Nlkc17AkX3cQMoI3KY68Ah41Eds9FY
         +dxANp8JpN8nU6z2zitSnO5t9+q84aOEjtN2MuFo5fRnwj7sWTIdPNo2K8ULchTshG4E
         L5cppFky0NgDyqJXOQVXFPb22VrzqPWePhOI7NPXSnhAgVS7Fmgu+wGH6XR49gvbBL5o
         iCwA==
X-Forwarded-Encrypted: i=1; AL+hErFPbMss/cInjJnBdw8ipdKeWwYlTqXKA4Y0U6elR8o801DFm/bQX/LTvYVkC3QMsxPFX1EHNGPxOnpLJ68HN14=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJX7ZHfpMvjswMIA8yT74KckxsMVl9Qz5wK7Nsm92tYxa0ilEd
	WRFx6VYDYS4kjQOy7DMFzbxPlLOuiQYtswlYDum3Pk6cZgh0D6R1Isrx
X-Gm-Gg: AZFdTZei1ggkX1U0pELDp7M2EEu0cd5LBbO1G1LQWw3jvVLP0hF/QtTzPRR4+8p8xyF
	FPeRRek+kazpvhrD+ZJzaD8R19HIic3FlBZ1JitQHcPhQLpeJbqy348xirjQZ828FnQMTOk8B41
	qBnO9oHQ9bPa1CHT7pDZ6INSbcaFHBe5M/Dpo5j2X6pQlykcFx2Zb+VSJ95ySF6bKEYDqfNsdpN
	Uev7UvdGX8gEKU4JZtawC1MZlzWo6Kz42UNHi5iflgCKI/GhkLdSf32k6rct0BQUXAYQiDELdb4
	MVnRw52gXatOuJ3cPo2RpercAAhvUKBhnIcwsvVtR5bak5M+WfLwipQdLbLbYBNMUNDgY5rg4tn
	hVs6v0TbAaTryqsvIxxknX490qsB04/JKX5Nafke/ho4QdBxAQabO+uPFYa6QgUxthkgZ9Rf8p2
	ttt1QuTw8yfQaKOvMcBjsyx8ztyg9ufd6vqY71Qjn5a+d7qjomo3PU6k2C7SkBwgZ+VR34AznIy
	DvRUCrONyBxqSenrLTJSNk9sBZvGHkVeG3FPxRbdq7Tw11ANAGtqEBAAkhEG5w7+5B7Ps1muqO0
	91zDdnmtEIvU5Is9JAxZ1SOGOSx2ccpVlLRT0/6i+WuJ9g==
X-Received: by 2002:a17:903:1446:b0:2ef:ddd6:7176 with SMTP id d9443c01a7336-2f5047f80aamr8189815ad.70.1797311081673;
        Mon, 14 Dec 2026 21:04:41 -0800 (PST)
Received: from localhost.localdomain ([167.205.22.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563b0sm5509115ad.29.2026.12.14.21.04.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:04:41 -0800 (PST)
From: Ahmad Wicaksono <supersonix03@gmail.com>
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
	broonie@kernel.org,
	linux-kselftest@vger.kernel.org,
	caomingpei@gmail.com,
	alan.maguire@oracle.com,
	paul.houssel@orange.com,
	Ahmad Wicaksono <supersonix03@gmail.com>
Subject: [PATCH bpf-next 0/2] libbpf: Fix a BTF dedup hang on recursive typedefs
Date: Tue, 15 Dec 2026 12:02:53 +0700
Message-ID: <20261215050257.8235-1-supersonix03@gmail.com>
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

Sashiko pointed out, as a pre-existing issue in its review of the array
comparison fix [1], that btf_dedup_identical_types() does not count
modifier and pointer steps against its depth limit, so a cycle with no
struct or union in it keeps it looping. Dedup accepts such cycles since
commit 3781413465df ("libbpf: Fix BTF dedup to support recursive typedef
definitions"), which added them for pahole on Go binaries: "type P *P"
is typedef P -> PTR -> P.

Patch 1 counts those steps. Patch 2 adds a selftest that hangs without
it.

I built the triggering BTF by hand from the shape described in patch 1.
I have not checked whether BTF that pahole generates for a real Go
binary reaches this path.

Testing:
- A standalone reproducer with the same input as the selftest spins in
  btf__dedup() before patch 1 and dedups successfully after it.
- The 33 dedup_tests cases from prog_tests/btf.c and the
  btf_dedup_split subtests, built outside test_progs against libbpf
  with and without patch 1, give the same results apart from the new
  subtest. split_module fails in both runs because bpf_testmod is not
  loaded here.
- Re-deduping the running kernel's vmlinux BTF and 14 module BTFs, as
  is and appended to a copy of themselves, gives identical type counts
  with and without patch 1.
- test_progs itself was not built or run.

[1] https://lore.kernel.org/bpf/20260908170133.923D41F00A3D@smtp.kernel.org/

Ahmad Wicaksono (2):
  libbpf: Count modifier steps in btf_dedup_identical_types() depth
  selftests/bpf: Test BTF dedup of a recursive typedef

 tools/lib/bpf/btf.c                                | 1 
 .../selftests/bpf/prog_tests/btf_dedup_split.c     | 55 ++++++++++++++++++++
 2 files changed, 56 insertions(+)

base-commit: 6e5c798392f3189a3e76e5cf52cb917460521052
-- 
2.43.0

